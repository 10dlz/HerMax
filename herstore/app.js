(function () {
  const html = document.documentElement;
  const catalogView = document.getElementById("catalogView");
  const detailView = document.getElementById("detailView");
  const settingsView = document.getElementById("settingsView");
  const accountView = document.getElementById("accountView");
  const RTDB_STORE = "https://hermax-app-default-rtdb.europe-west1.firebasedatabase.app/herstore";
  const reviewsCache = {};
  let fbAuth = null;
  let fbUser = null;
  if (typeof firebase !== "undefined") {
    try {
      if (!firebase.apps.length) {
        firebase.initializeApp({
          apiKey: "AIzaSyCNgBSYNdVmwewbW-8yybKvpxweZZjLhsY",
          authDomain: "hermax-app.firebaseapp.com",
          databaseURL: "https://hermax-app-default-rtdb.europe-west1.firebasedatabase.app",
          projectId: "hermax-app",
          appId: "1:526126871825:web:e91072e8c0f77e177548b0"
        });
      }
      fbAuth = firebase.auth();
      fbAuth.onAuthStateChanged(async (u) => {
        fbUser = u || null;
        if (fbUser) {
          try {
            const res = await fetch(`${RTDB_STORE}/uidMap/${fbUser.uid}.json`, { cache: "no-store" });
            const mapped = res.ok ? await res.json() : null;
            if (mapped && mapped.handle) {
              localStorage.setItem("herstore_user", JSON.stringify({
                uid: fbUser.uid,
                handle: mapped.handle,
                name: mapped.name || fbUser.displayName || mapped.handle
              }));
            } else {
              localStorage.removeItem("herstore_user");
            }
          } catch (_) {}
        } else {
          const curLocal = getUser();
          if (!curLocal || !curLocal.tgId) localStorage.removeItem("herstore_user");
        }
        if (fbUser || getUser()) {
          if (window.location.hash === "#account" || window.location.hash.startsWith("#app=")) {
            handleRoute();
          }
        }
      });
    } catch (_) {}
  }
  const VERIFIED_BADGE = `<span class="verified-badge" title="Подтверждённый разработчик"><svg viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M12 2 14.9 4.2l3.6-.3 1.1 3.4 3 2-1.1 3.4 1.1 3.4-3 2-1.1 3.4-3.6-.3L12 22l-2.9-2.2-3.6.3-1.1-3.4-3-2 1.1-3.4-1.1-3.4 3-2 1.1-3.4 3.6.3L12 2zm-1.2 13.3 5.5-5.5-1.4-1.4-4.1 4.1-1.9-1.9-1.4 1.4 3.3 3.3z"/></svg></span>`;
  function avatarInnerHtml(avatar, label) {
    if (avatar && (avatar.startsWith("http") || avatar.startsWith("data:image/") || avatar.startsWith("assets/"))) {
      return `<img src="${escapeHtml(avatar)}" alt="" />`;
    }
    return escapeHtml(String(label || "H").charAt(0).toUpperCase());
  }
  function authorHtml(handle, name, avatar) {
    const h = String(handle || "").toLowerCase();
    const isDev = h === "dlz10";
    const av = name ? `<span class="mini-avatar">${avatarInnerHtml(avatar, name)}</span>` : "";
    const label = name ? `${av}${escapeHtml(name)} <span class="review-meta">@${escapeHtml(h)}</span>` : `@${escapeHtml(h)}`;
    return `<a href="#u=${encodeURIComponent(h)}" data-stop-card style="color:inherit;text-decoration:none;display:inline-flex;align-items:center;gap:6px;">${label}${isDev ? VERIFIED_BADGE : ""}</a>`;
  }
  const BADGE_DEFS = {
    verified: { label: "Проверенный", icon: "assets/icons/badge_verified.svg" },
    hermax: { label: "HerMax", icon: "assets/icons/badge_hermax.svg" },
    flame: { label: "Огонёк", icon: "assets/icons/badge_flame.svg" },
    friend: { label: "Друг", icon: "assets/icons/badge_friend.svg" },
    music: { label: "Меломан", icon: "assets/icons/badge_music.svg" }
  };
  function renderBadgesHtml(badgeMap, isDev) {
    const map = Object.assign({}, badgeMap || {});
    if (isDev) { map.verified = true; map.hermax = true; map.flame = true; }
    const keys = Object.keys(map).filter((k) => map[k] && BADGE_DEFS[k]);
    if (!keys.length) return "";
    return `<div class="profile-badges-row">${keys.map((k) => `<span class="profile-badge-pill"><img src="${BADGE_DEFS[k].icon}" alt="" /><span>${escapeHtml(BADGE_DEFS[k].label)}</span></span>`).join("")}</div>`;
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
      category: "messenger",
      name: "HerMax",
      base: "MAX 26.34.1",
      baseVersion: "26.34.1",
      version: "2.2",
      packageName: "ru.oneme.app",
      minAndroid: "Android 8.0+",
      sizeMb: "74.6 МБ",
      publishedAt: "2026-11-27",
      available: true,
      statusType: "available",
      statusLabel: "v2.2 · Скачать",
      icon: "assets/icons/icon_hermax.svg",
      apkUrl: "https://github.com/10dlz/HerMax/releases/download/v2.2/HerMax.apk",
      mirrorUrl: "https://hermax-app.web.app/download/HerMax.apk",
      repoUrl: "https://github.com/10dlz/HerMax",
      telegramUrl: "https://t.me/HerMaxs",
      telegramLabel: "@HerMaxs",
      sha256: "d1a2914003b01e4f7f2f0c6a6e8b4b73eaac4fa8228d3a5e72a695ca69d89010",
      shortDesc: "Мод клиента MAX: настройки Material You, музыка и значки в профиле, рамки аватаров, огоньки и обход VPN.",
      tags: ["MAX 26.34.1", "74.6 МБ", "ru.oneme.app"],
      features: [
        { title: "Оформление Material You и Liquid Glass", text: "Темы (Фиолет, Океан, Лаванда, Моно), выбор акцента Monet, UI Zoom 85%–130%, стеклянная нижняя панель и свои .ttf/.otf шрифты." },
        { title: "Музыка и значки с облачной синхронизацией", text: "Поиск треков и 30-сек превью в профиле, 9 рамок с обрезкой аватара (Волна, Сквиркл, Соты, Неон, Кольцо и др.), бейджи HerMax, Галочка и Друг разработчика." },
        { title: "AyuGram, огоньки и VPN", text: "Анти-удаление и журнал правок с архивом, скрытие прослушивания ГС, нечиталка и оффлайн-режим, огоньки 1-на-1 с заморозкой на 24ч, обход детекта VPN и подтверждение звонка." }
      ],
      screens: [
        { src: "assets/screens/mockup_settings_studio_1080x1920.png", title: "HerMax Studio" },
        { src: "assets/screens/mockup_profile_music_badges_1080x1920.png", title: "Профиль, музыка и значки" },
        { src: "assets/screens/mockup_chats_streaks_1080x1920.png", title: "Личные чаты и огоньки" },
        { src: "assets/screens/mockup_welcome_banner_1080x1920.png", title: "Приветственная плашка" }
      ],
      changelog: [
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
        "Полностью удалите оригинальный MAX перед установкой (подписи пакетов различаются). Проверьте клонирование приложений и Второе пространство, чтобы не осталось дубликата.",
        "Скачайте HerMax.apk напрямую с GitHub Releases или с зеркала Firebase и разрешите установку из этого источника.",
        "Последующие обновления приходят автоматически при запуске или через HerMax Studio → Система."
      ]
    },
    hergram: {
      id: "hergram",
      category: "messenger",
      name: "HerGram",
      base: "Telegram Android",
      baseVersion: "13.1.1",
      version: "2.0",
      packageName: "xyz.dlz10.hergram",
      minAndroid: "Android 6.0+ · arm64",
      sizeMb: "37.8 МБ",
      publishedAt: "2026-11-28",
      available: true,
      statusType: "available",
      statusLabel: "v2.0 · Скачать",
      icon: "assets/icons/icon_hergram.svg",
      apkUrl: "https://github.com/10dlz/HerGram/releases/download/v2.0/HerGram-2.0-arm64.apk",
      mirrorUrl: "",
      repoUrl: "https://github.com/10dlz/HerGram",
      telegramUrl: "https://t.me/HerGramMod",
      telegramLabel: "@HerGramMod",
      sha256: "11870c90a5b83367c379d21aee3bf77371396d827fdd4aa711dbac1547314854",
      shortDesc: "Чистый клиент Telegram на базе открытых модулей xyz.dlz10.hergram: Material You 3 Violet, облачные бейджи и профиль в Firebase, анти-удаление, котики HerMax.",
      tags: ["Telegram", "37.8 МБ", "xyz.dlz10.hergram"],
      features: [
        { title: "HerMax Material You 3 Violet", text: "Тёмно-фиолетовая палитра, динамические цвета Android 12+, 4 формы аватарок и 6 иконок лаунчера со скруглённой H без подписки." },
        { title: "Облачные бейджи и профиль Firebase", text: "Автосинхронизация бейджей в чатах, сообщениях и профиле через Firebase RTDB, облачный баннер и градиент профиля без ботов." },
        { title: "Анти-удаление, чистые ссылки и котики", text: "Локальное сохранение удалённых сообщений [Удалено], история правок, очистка UTM/fbclid-меток, режим стримера и 4 маскота HerKittyVault с мурлыканьем." }
      ],
      screens: [],
      changelog: [
        {
          tag: "v2.0",
          date: "2026-11-28",
          items: [
            "Полностью переписанная clean-room архитектура xyz.dlz10.hergram (код и патч хуков открыты на GitHub)",
            "Фирменная тема Material You 3 Violet, облачные бейджи и профиль через Firebase RTDB",
            "Исправлена вечная загрузка при входе (таймауты, 15-сек watchdog и выбор прокси)",
            "Анти-удаление, история правок, очистка трекинг-ссылок, режим стримера и пасхалка HerKittyVault"
          ]
        }
      ],
      installSteps: [
        "У HerGram отдельный пакет xyz.dlz10.hergram — удалять официальный Telegram не нужно, клиенты работают параллельно (arm64).",
        "Скачайте HerGram-2.0-arm64.apk напрямую с GitHub Releases и разрешите установку из этого источника.",
        "Обновления и облачные значки подтягиваются автоматически через Firebase RTDB проекта."
      ]
    },
    hertok: {
      id: "hertok",
      category: "media",
      name: "HerTok",
      base: "TikTok 47.2.41",
      baseVersion: "47.2.41",
      version: "2.0.0",
      packageName: "com.zhiliaoapp.musically",
      minAndroid: "Android 6.0+ · arm64",
      sizeMb: "360.5 МБ",
      publishedAt: "2026-11-28",
      available: true,
      statusType: "available",
      statusLabel: "v2.0.0 · Скачать",
      icon: "assets/icons/icon_hertok.svg",
      apkUrl: "https://github.com/10dlz/HerTok/releases/download/v2.0.0/HerTok.apk",
      mirrorUrl: "",
      repoUrl: "https://github.com/10dlz/HerTok",
      telegramUrl: "https://t.me/HerT0k",
      telegramLabel: "@HerT0k",
      sha256: "5b2e2beee12d771d414e80c2b04317873ff7d24df60cf188a072722798b0584c",
      shortDesc: "Чистый мод TikTok 47.2.41 в стиле Material You 3 Duotone: Liquid Glass с GPU-блюром, без рекламы, SponsorSkip, 60 регионов, скачивание без водяного знака.",
      tags: ["TikTok 47.2.41", "360.5 МБ", "com.zhiliaoapp.musically"],
      features: [
        { title: "Material You 3 и Liquid Glass", text: "Палитры Violet, Ocean, Lavender, Mono, перекраска акцента по всему приложению, плавающая капсула с живым GPU-блюром Android 12+ и долгое нажатие «Профиль» для входа в Studio." },
        { title: "Лента без рекламы, плеер 120 Гц и скачивание", text: "Блокировка рекламы в ленте, поиске и splash, SponsorBlock-интро, скорость 0.75x–4x (Speed Lock), волнистый скраббер, защита глаз BurnEye и сохранение видео/MP3 без водяного знака." },
        { title: "60+ регионов, приватность и бейджи", text: "Смена страны и SIM (MCC/MNC), режим Призрак, огоньки, копирование комментариев и стикеров, AB-флаги, экспорт/импорт настроек JSON и вход Google через браузер." }
      ],
      screens: [],
      changelog: [
        {
          tag: "v2.0.0",
          date: "2026-11-28",
          items: [
            "Полностью новая clean-room архитектура HerTok Studio 2.0 (23 Java-модуля без сторонних баз, открыта для аудита на GitHub)",
            "Material You 3 Duotone (Violet / Ocean / Lavender / Mono), акцент по всему TikTok и Liquid Glass с GPU-блюром",
            "Блокировка рекламы, фильтр по свежести и чёрный список слов, 120 Гц, скорость до 4x, SponsorSkip и волнистый ползунок",
            "60+ стран региона, скачивание без водяного знака, чистые ссылки, режим Призрак, огоньки и бэкап настроек в JSON"
          ]
        }
      ],
      installSteps: [
        "У HerTok сохранён пакет com.zhiliaoapp.musically (arm64, без root). Перед установкой полностью удалите официальный TikTok.",
        "Скачайте HerTok.apk напрямую с GitHub Releases и разрешите установку из этого источника. Для входа в Google-аккаунт в Studio включён браузерный OAuth-обход.",
        "Откройте HerTok Studio через баннер в настройках TikTok или долгим нажатием на вкладку «Профиль»."
      ]
    }
  };

  let currentFilter = "all";
  let currentQuery = "";
  let currentDetailTab = "overview";
  let snackbarTimer = null;

  function showSnackbar(msg) {
    if (!snackbar) return;
    snackbar.textContent = msg;
    snackbar.classList.add("show");
    clearTimeout(snackbarTimer);
    snackbarTimer = setTimeout(() => snackbar.classList.remove("show"), 2200);
  }

  function escapeHtml(str) {
    return String(str)
      .replace(/&/g, "&amp;")
      .replace(/</g, "&lt;")
      .replace(/>/g, "&gt;")
      .replace(/"/g, "&quot;")
      .replace(/'/g, "&#39;");
  }

  function applyTheme(seed, mode) {
    const safeSeed = THEME_COLORS[seed] ? seed : "violet";
    const safeMode = mode === "dark" ? "dark" : "light";
    html.setAttribute("data-seed", safeSeed);
    html.setAttribute("data-mode", safeMode);

    document.querySelectorAll(".seed-btn").forEach((btn) => {
      btn.classList.toggle("active", btn.getAttribute("data-seed") === safeSeed);
    });

    if (themeColorMeta) {
      themeColorMeta.setAttribute("content", THEME_COLORS[safeSeed][safeMode]);
    }

    try {
      localStorage.setItem("herstore_seed", safeSeed);
      localStorage.setItem("herstore_mode", safeMode);
    } catch (_) {}
  }

  function initTheme() {
    let savedSeed = "violet";
    let savedMode = "light";
    try {
      savedSeed = localStorage.getItem("herstore_seed") || "violet";
      savedMode = localStorage.getItem("herstore_mode") || "light";
      if (localStorage.getItem("herstore_compact") === "1") document.body.classList.add("compact-cards");
    } catch (_) {}
    applyTheme(savedSeed, savedMode);

    document.querySelectorAll(".seed-btn").forEach((btn) => {
      btn.addEventListener("click", () => {
        applyTheme(btn.getAttribute("data-seed"), html.getAttribute("data-mode"));
      });
    });

    const modeBtn = document.getElementById("modeBtn");
    if (modeBtn) {
      modeBtn.addEventListener("click", () => {
        const nextMode = html.getAttribute("data-mode") === "dark" ? "light" : "dark";
        applyTheme(html.getAttribute("data-seed"), nextMode);
      });
    }
  }

  function renderCatalog() {
    const list = Object.values(APPS).filter((app) => {
      if (currentFilter !== "all" && app.category !== currentFilter) return false;
      if (currentQuery) {
        const hay = `${app.name} ${app.base} ${app.packageName} ${app.shortDesc}`.toLowerCase();
        if (!hay.includes(currentQuery)) return false;
      }
      return true;
    });

    appsGrid.innerHTML = "";
    emptySearch.classList.toggle("hidden", list.length > 0);

    list.forEach((app) => {
      const card = document.createElement("article");
      card.className = `surface-card app-card ${app.apkUrl ? "is-available" : ""} clickable`;
      card.setAttribute("data-app-card", app.id);

      const metaPills = app.tags
        .map((tag) => `<span class="meta-pill">${escapeHtml(tag)}</span>`)
        .join("");

      const actionButtons = app.apkUrl
        ? `
          <a class="m3-btn m3-btn-filled grow" href="${escapeHtml(app.apkUrl)}" data-stop-card>Скачать APK</a>
          <button class="m3-btn m3-btn-tonal" type="button" data-open-app="${escapeHtml(app.id)}">Подробнее</button>
        `
        : `
          <button class="m3-btn m3-btn-tonal grow" type="button" data-open-app="${escapeHtml(app.id)}">Подробнее · ${escapeHtml(app.sizeMb)}</button>
          <a class="m3-btn m3-btn-outlined" href="${escapeHtml(app.telegramUrl)}" target="_blank" rel="noopener noreferrer" data-stop-card>${escapeHtml(app.telegramLabel || "Telegram")}</a>
        `;

      card.innerHTML = `
        <div class="app-card-top">
          <div class="app-id-block">
            <img class="app-icon" src="${escapeHtml(app.icon)}" alt="${escapeHtml(app.name)}" width="60" height="60" />
            <div class="app-title-wrap">
              <h2 class="app-name">${escapeHtml(app.name)}</h2>
              <div class="app-base">${escapeHtml(app.base)} · ${authorHtml("dlz10")}</div>
            </div>
          </div>
          <span class="status-badge ${escapeHtml(app.statusType)}">${escapeHtml(app.statusLabel)}</span>
        </div>

        <p class="app-desc">${escapeHtml(app.shortDesc)}</p>

        <div class="app-meta-row">${metaPills}</div>

        <div class="app-actions">${actionButtons}</div>
      `;

      card.addEventListener("click", (ev) => {
        if (ev.target.closest("[data-stop-card]")) return;
        openApp(app.id);
      });

      appsGrid.appendChild(card);
    });
  }

  function renderDetail(appId) {
    const app = APPS[appId];
    if (!app) {
      showCatalog();
      return;
    }

    catalogView.classList.add("hidden");
    detailView.classList.remove("hidden");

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

    const actionsHtml = app.apkUrl
      ? `
        <a class="m3-btn m3-btn-filled" href="${escapeHtml(app.apkUrl)}">Скачать APK (${escapeHtml(app.sizeMb)})</a>
        ${app.mirrorUrl ? `<a class="m3-btn m3-btn-tonal" href="${escapeHtml(app.mirrorUrl)}" target="_blank" rel="noopener noreferrer">Зеркало Firebase</a>` : ""}
        ${app.repoUrl ? `<a class="m3-btn m3-btn-outlined" href="${escapeHtml(app.repoUrl)}" target="_blank" rel="noopener noreferrer"><svg viewBox="0 0 24 24" width="16" height="16" fill="none" stroke="currentColor" stroke-width="2.1" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m8 18-6-6 6-6" /><path d="m16 6 6 6-6 6" /></svg><span>Открытый код</span></a>` : ""}
        <a class="m3-btn m3-btn-outlined" href="${escapeHtml(app.telegramUrl)}" target="_blank" rel="noopener noreferrer">Telegram ${escapeHtml(app.telegramLabel || "")}</a>
      `
      : `
        <button class="m3-btn m3-btn-tonal" type="button" disabled>Ожидает загрузки APK (${escapeHtml(app.sizeMb)})</button>
        <a class="m3-btn m3-btn-outlined" href="${escapeHtml(app.telegramUrl)}" target="_blank" rel="noopener noreferrer">Канал ${escapeHtml(app.telegramLabel || "")}</a>
      `;

    const statsHtml = `
      <div class="stat-item"><span class="stat-label">Версия мода</span><span class="stat-val">${escapeHtml(app.version)}</span></div>
      <div class="stat-item"><span class="stat-label">База клиента</span><span class="stat-val">${escapeHtml(app.baseVersion)}</span></div>
      <div class="stat-item"><span class="stat-label">Размер APK</span><span class="stat-val">${escapeHtml(app.sizeMb)}</span></div>
      <div class="stat-item"><span class="stat-label">Собран</span><span class="stat-val">${escapeHtml(app.publishedAt)}</span></div>
    `;

    const tabsHtml = tabs
      .map((t) => `<button class="m3-chip ${t.id === currentDetailTab ? "active" : ""}" type="button" data-detail-tab="${escapeHtml(t.id)}">${escapeHtml(t.label)}</button>`)
      .join("");

    let panelHtml = "";
    if (currentDetailTab === "overview") {
      panelHtml = `
        ${app.uploadNotice && !app.apkUrl ? `<div class="sha-box" style="margin-top:0;margin-bottom:16px;"><div class="info-text">${escapeHtml(app.uploadNotice)}</div></div>` : ""}
        <h3>Основные возможности</h3>
        <ul class="plain-list">
          ${app.features.map((f) => `<li><strong>${escapeHtml(f.title)}:</strong> ${escapeHtml(f.text)}</li>`).join("")}
        </ul>
      `;
    } else if (currentDetailTab === "screens") {
      panelHtml = `
        <h3>Экраны приложения</h3>
        <div class="screens-rail">
          ${app.screens
            .map(
              (s) => `
                <button class="screen-thumb" type="button" data-zoom-src="${escapeHtml(s.src)}" data-zoom-title="${escapeHtml(s.title)}">
                  <img src="${escapeHtml(s.src)}" alt="${escapeHtml(s.title)}" />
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
        ${app.changelog
          .map(
            (rel) => `
              <div class="release-block">
                <div class="release-head">
                  <h4>${escapeHtml(rel.tag)}</h4>
                  <span class="release-date">${escapeHtml(rel.date)}</span>
                </div>
                <ul class="plain-list">
                  ${rel.items.map((item) => `<li>${escapeHtml(item)}</li>`).join("")}
                </ul>
              </div>
            `
          )
          .join("")}
      `;
    } else if (currentDetailTab === "install") {
      panelHtml = `
        <h3>Установка</h3>
        <ul class="plain-list">
          ${app.installSteps.map((step) => `<li>${escapeHtml(step)}</li>`).join("")}
        </ul>
        <div class="sha-box">
          <div>
            <div class="stat-label">Контрольная сумма SHA-256 (<code>${escapeHtml(app.packageName)}</code>)</div>
            <div class="sha-value mono">${escapeHtml(app.sha256)}</div>
          </div>
          <button class="m3-btn m3-btn-tonal" type="button" id="copyDetailShaBtn">Копировать SHA-256</button>
        </div>
      `;
    } else if (currentDetailTab === "reviews") {
      const user = getUser();
      const items = reviewsCache[app.id] || null;
      const avg = items && items.length ? (items.reduce((s, r) => s + r.rating, 0) / items.length).toFixed(1) : null;
      panelHtml = `
        <div style="display:flex;align-items:center;justify-content:space-between;gap:12px;flex-wrap:wrap;">
          <h3 style="margin:0;">Отзывы ${avg ? `· ★ ${avg} (${items.length})` : ""}</h3>
        </div>
        ${user ? `
          <form id="reviewForm" style="margin-top:14px;">
            <div class="stars-row" id="starsPicker">
              ${[1, 2, 3, 4, 5].map((n) => `<button type="button" class="star-btn ${n === 5 ? "active" : ""}" data-star="${n}">★ ${n}</button>`).join("")}
            </div>
            <textarea class="m3-input" id="reviewText" maxlength="600" placeholder="Напишите ваш отзыв о ${escapeHtml(app.name)}..." required></textarea>
            <input type="text" id="reviewHp" tabindex="-1" autocomplete="off" style="position:absolute;left:-9999px;opacity:0;height:0;width:0;" aria-hidden="true" />
            <button class="m3-btn m3-btn-filled" type="submit">Опубликовать от имени @${escapeHtml(user.handle)}</button>
          </form>
        ` : `
          <div class="sha-box" style="margin-top:14px;">
            <div class="info-text">Войдите или зарегистрируйтесь, чтобы оставить отзыв и оценку.</div>
            <a class="m3-btn m3-btn-tonal" href="#account">Войти в аккаунт</a>
          </div>
        `}
        <div class="review-list" id="reviewsList">
          ${items === null
            ? `<p class="info-text">Загрузка отзывов...</p>`
            : items.length === 0
              ? `<p class="info-text">Пока нет отзывов — станьте первым!</p>`
              : items.map((r) => `
                <div class="review-item">
                  <div class="review-head">
                    <span class="review-author">${authorHtml(r.handle, r.author, r.avatar)}</span>
                    <div style="display:flex;align-items:center;gap:8px;">
                      <span class="review-stars">${"★".repeat(r.rating)}${"☆".repeat(5 - r.rating)}</span>
                      ${(user && user.handle === "dlz10" && r._key) ? `<button type="button" class="review-del-btn" data-del-review="${escapeHtml(r._key)}">Удалить</button>` : ""}
                    </div>
                  </div>
                  <div class="info-text" style="margin:0;">${escapeHtml(censorText(r.text))}</div>
                </div>
              `).join("")}
        </div>
      `;
    }

    detailView.innerHTML = `
      <div class="back-row">
        <button class="m3-btn m3-btn-text" type="button" id="backToCatalogBtn">← Назад в каталог</button>
      </div>

      <article class="surface-card">
        <div class="detail-hero">
          <div class="detail-identity">
            <img class="detail-icon" src="${escapeHtml(app.icon)}" alt="${escapeHtml(app.name)}" width="78" height="78" />
            <div>
              <div class="detail-title-row">
                <h1 class="detail-title">${escapeHtml(app.name)}</h1>
                <span class="status-badge ${escapeHtml(app.statusType)}">${escapeHtml(app.statusLabel)}</span>
              </div>
              <p class="detail-sub">${escapeHtml(app.base)} · ${escapeHtml(app.minAndroid)} · ${escapeHtml(app.packageName)} · Автор: ${authorHtml("dlz10")}</p>
            </div>
          </div>

          <div class="detail-actions">${actionsHtml}</div>
        </div>

        <div class="detail-stats">${statsHtml}</div>
      </article>

      <div class="detail-tabs" role="tablist">${tabsHtml}</div>

      <section class="surface-card detail-panel">${panelHtml}</section>
    `;

    const backBtn = document.getElementById("backToCatalogBtn");
    if (backBtn) {
      backBtn.addEventListener("click", () => {
        window.location.hash = "#/";
      });
    }

    detailView.querySelectorAll("[data-detail-tab]").forEach((btn) => {
      btn.addEventListener("click", () => {
        currentDetailTab = btn.getAttribute("data-detail-tab") || "overview";
        renderDetail(appId);
      });
    });

    detailView.querySelectorAll("[data-zoom-src]").forEach((btn) => {
      btn.addEventListener("click", () => {
        openLightbox(btn.getAttribute("data-zoom-src"), btn.getAttribute("data-zoom-title"));
      });
    });

    const copySha = document.getElementById("copyDetailShaBtn");
    if (copySha) {
      copySha.addEventListener("click", async () => {
        try {
          await navigator.clipboard.writeText(app.sha256);
          showSnackbar("SHA-256 скопирован");
        } catch (_) {
          showSnackbar(app.sha256);
        }
      });
    }

    if (currentDetailTab === "reviews") {
      if (reviewsCache[app.id] === undefined) {
        loadReviews(app.id);
      }
      let chosenStar = 5;
      detailView.querySelectorAll("[data-star]").forEach((b) => {
        b.addEventListener("click", () => {
          chosenStar = Number(b.getAttribute("data-star")) || 5;
          detailView.querySelectorAll("[data-star]").forEach((x) => {
            x.classList.toggle("active", Number(x.getAttribute("data-star")) === chosenStar);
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
          const lastAt = Number(sessionStorage.getItem("hs_last_rev") || 0);
          if (now - lastAt < 10000) { showSnackbar("Подождите 10 секунд перед следующей отправкой"); return; }
          const u = getUser();
          const txtEl = document.getElementById("reviewText");
          const text = censorText(txtEl ? txtEl.value.trim() : "");
          if (!u || (!fbUser && !u.tgId) || text.length < 2) { showSnackbar("Войдите и введите минимум 2 символа"); return; }
          sessionStorage.setItem("hs_last_rev", String(now));
          const entry = { author: u.name, handle: u.handle, rating: chosenStar, text, ts: Date.now() };
          if (u.avatar) entry.avatar = u.avatar;
          if (u.tgId) entry.tgId = u.tgId;
          try {
            const uidKey = fbUser ? fbUser.uid : `tg_${u.tgId}`;
            const q = fbUser ? `?auth=${encodeURIComponent(await fbUser.getIdToken())}` : "";
            const res = await fetch(`${RTDB_STORE}/reviews/${app.id}/${uidKey}.json${q}`, {
              method: "PUT",
              headers: { "Content-Type": "application/json" },
              body: JSON.stringify(entry)
            });
            if (!res.ok) throw new Error("RTDB error");
            entry._key = uidKey;
            reviewsCache[app.id] = [entry, ...(reviewsCache[app.id] || []).filter((x) => x._key !== uidKey)];
            showSnackbar("Отзыв опубликован!");
            renderDetail(appId);
          } catch (_) {
            showSnackbar("Ошибка отправки отзыва");
          }
        });
      }
      detailView.querySelectorAll("[data-del-review]").forEach((btn) => {
        btn.addEventListener("click", async () => {
          const rKey = btn.getAttribute("data-del-review");
          if (!rKey || !fbUser) { showSnackbar("Для удаления войдите через Google как @dlz10"); return; }
          try {
            const tok = await fbUser.getIdToken();
            const res = await fetch(`${RTDB_STORE}/reviews/${app.id}/${rKey}.json?auth=${encodeURIComponent(tok)}`, { method: "DELETE" });
            if (!res.ok) throw new Error("delete failed");
            reviewsCache[app.id] = (reviewsCache[app.id] || []).filter((x) => x._key !== rKey);
            showSnackbar("Отзыв удалён");
            renderDetail(appId);
          } catch (_) {
            showSnackbar("Нет прав на удаление");
          }
        });
      });
    }
  }

  function getUser() {
    try {
      const raw = localStorage.getItem("herstore_user");
      return raw ? JSON.parse(raw) : null;
    } catch (_) { return null; }
  }

  async function sha256Hex(str) {
    const buf = await crypto.subtle.digest("SHA-256", new TextEncoder().encode(str));
    return Array.from(new Uint8Array(buf)).map((b) => b.toString(16).padStart(2, "0")).join("");
  }

  async function loadReviews(appId) {
    try {
      const res = await fetch(`${RTDB_STORE}/reviews/${appId}.json`, { cache: "no-store" });
      const data = res.ok ? await res.json() : null;
      const arr = data ? Object.entries(data).filter(([, x]) => x && x.text).map(([k, x]) => ({ ...x, _key: k })).sort((a, b) => (b.ts || 0) - (a.ts || 0)) : [];
      reviewsCache[appId] = arr;
    } catch (_) {
      reviewsCache[appId] = [];
    }
    if (window.location.hash === `#app=${appId}` && currentDetailTab === "reviews") {
      renderDetail(appId);
    }
  }

  function showCatalog() {
    if (settingsView) settingsView.classList.add("hidden");
    if (accountView) accountView.classList.add("hidden");
    detailView.classList.add("hidden");
    catalogView.classList.remove("hidden");
    renderCatalog();
  }

  function openApp(appId) {
    currentDetailTab = "overview";
    window.location.hash = `#app=${appId}`;
  }

  function renderSettings() {
    if (!settingsView) return;
    catalogView.classList.add("hidden");
    detailView.classList.add("hidden");
    settingsView.classList.remove("hidden");

    const curSeed = html.getAttribute("data-seed") || "violet";
    const curMode = html.getAttribute("data-mode") || "light";
    let compact = false;
    try { compact = localStorage.getItem("herstore_compact") === "1"; } catch (_) {}

    const seeds = [
      { id: "violet", label: "Фиолет" },
      { id: "ocean", label: "Океан" },
      { id: "sage", label: "Шалфей" },
      { id: "mono", label: "Моно" }
    ];

    settingsView.innerHTML = `
      <div class="settings-page">
        <div class="settings-head">
          <a class="m3-btn m3-btn-tonal" href="#/">← Назад</a>
          <h1>Настройки</h1>
        </div>

        <div class="settings-group-title">Внешний вид</div>
        <div class="settings-stack">
          <div class="settings-card">
            <div class="settings-label">Тема оформления</div>
            <div class="settings-pills">
              <button class="settings-pill ${curMode === "light" ? "active" : ""}" data-set-mode="light" type="button">Светлая</button>
              <button class="settings-pill ${curMode === "dark" ? "active" : ""}" data-set-mode="dark" type="button">Тёмная</button>
            </div>
          </div>
          <div class="settings-card">
            <div class="settings-label">Палитра Material You 3</div>
            <div class="settings-pills">
              ${seeds.map((s) => `<button class="settings-pill ${curSeed === s.id ? "active" : ""}" data-set-seed="${s.id}" type="button">${s.label}</button>`).join("")}
            </div>
          </div>
        </div>

        <div class="settings-group-title">Каталог</div>
        <div class="settings-stack">
          <div class="settings-card settings-row">
            <div>
              <div class="settings-label" style="margin-bottom:2px">Компактные карточки</div>
              <div class="settings-sub">Скрывать теги версии и пакета на главной странице</div>
            </div>
            <button id="compactSwitch" class="m3-switch" type="button" role="switch" aria-checked="${compact ? "true" : "false"}" aria-label="Компактные карточки"></button>
          </div>
        </div>

        <div class="settings-group-title">О магазине HerStore</div>
        <div class="settings-stack">
          <a class="settings-card settings-link-row" href="download/HerStore.apk" download>
            <div>
              <div class="settings-label" style="margin-bottom:2px">Скачать приложение HerStore (Android APK)</div>
              <div class="settings-sub">Версия 1.0 · xyz.dlz10.herstore · Android 7.0+</div>
            </div>
            <span class="settings-chev">›</span>
          </a>
          <a class="settings-card settings-link-row" href="https://github.com/10dlz/HerStore/releases/download/v1.0/HerStore.ipa">
            <div>
              <div class="settings-label" style="margin-bottom:2px">Скачать HerStore для iPhone (.ipa)</div>
              <div class="settings-sub">Версия 1.0 · iOS 15.0+ · AltStore / SideStore / ESign</div>
            </div>
            <span class="settings-chev">›</span>
          </a>
          <a class="settings-card settings-link-row" href="https://t.me/HerDlz10" target="_blank" rel="noopener noreferrer">
            <div>
              <div class="settings-label" style="margin-bottom:2px">Telegram-канал @HerDlz10</div>
              <div class="settings-sub">Новости обновлений HerMax, HerGram и HerTok</div>
            </div>
            <span class="settings-chev">›</span>
          </a>
          <a class="settings-card settings-link-row" href="https://t.me/dlz10" target="_blank" rel="noopener noreferrer">
            <div>
              <div class="settings-label" style="margin-bottom:2px">Разработчик @dlz10</div>
              <div class="settings-sub">Обратная связь и вопросы по модам</div>
            </div>
            <span class="settings-chev">›</span>
          </a>
          <div class="settings-card">
            <div class="settings-label" style="margin-bottom:2px">Права и лицензия</div>
            <div class="settings-sub">HerStore · @dlz10.xyz · All Rights Reserved (Read-Only audit).</div>
          </div>
        </div>
      </div>
    `;

    settingsView.querySelectorAll("[data-set-mode]").forEach((b) => {
      b.addEventListener("click", () => {
        applyTheme(html.getAttribute("data-seed"), b.getAttribute("data-set-mode"));
        renderSettings();
      });
    });
    settingsView.querySelectorAll("[data-set-seed]").forEach((b) => {
      b.addEventListener("click", () => {
        applyTheme(b.getAttribute("data-set-seed"), html.getAttribute("data-mode"));
        renderSettings();
      });
    });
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

  function renderAccount() {
    if (!accountView) return;
    catalogView.classList.add("hidden");
    detailView.classList.add("hidden");
    if (settingsView) settingsView.classList.add("hidden");
    accountView.classList.remove("hidden");

    const user = getUser();
    if ((fbUser && user) || (user && user.tgId)) {
      accountView.innerHTML = `
        <div class="settings-page auth-box">
          <div class="settings-head">
            <a class="m3-btn m3-btn-tonal" href="#/">← В каталог</a>
            <h1>Аккаунт</h1>
          </div>
          <div class="surface-card" style="text-align:center;">
            <div class="auth-avatar">${avatarInnerHtml(user.avatar, user.name || user.handle)}</div>
            <h2 style="margin:4px 0 2px;">${escapeHtml(user.name)} ${user.handle === "dlz10" ? VERIFIED_BADGE : ""}</h2>
            <p class="info-text" style="margin:0 0 12px;">@${escapeHtml(user.handle)} · Вход выполнен</p>
            ${renderBadgesHtml({}, user.handle === "dlz10")}
            <div class="avatar-presets">
              ${["assets/cats/kitty_h_lavender.webp", "assets/cats/kitty_send_purple.webp", "assets/cats/kitty_music_purple.webp", "assets/cats/kitty_h_dark.webp"].map((p) => `<button type="button" class="avatar-preset-btn" data-set-avatar="${p}" title="Поставить котика"><img src="${p}" alt="" /></button>`).join("")}
            </div>
            <div style="display:flex;gap:8px;justify-content:center;flex-wrap:wrap;margin-top:10px;">
              <label class="m3-btn m3-btn-tonal" style="cursor:pointer;">Загрузить фото<input id="avatarFileInput" type="file" accept="image/*" hidden /></label>
              <a class="m3-btn m3-btn-tonal" href="#u=${escapeHtml(user.handle)}">Мой профиль</a>
              <button class="m3-btn m3-btn-outlined" id="logoutBtn" type="button">Выйти</button>
            </div>
          </div>
        </div>
      `;
      const saveNewAvatar = async (avVal) => {
        try {
          const q = fbUser ? `?auth=${encodeURIComponent(await fbUser.getIdToken())}` : "";
          const body = { avatar: avVal };
          if (user.tgId) body.tgId = user.tgId;
          const res = await fetch(`${RTDB_STORE}/accounts/${user.handle}.json${q}`, {
            method: "PATCH",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify(body)
          });
          if (!res.ok) throw new Error("avatar save failed");
          user.avatar = avVal;
          localStorage.setItem("herstore_user", JSON.stringify(user));
          showSnackbar("Аватарка обновлена!");
          renderAccount();
        } catch (_) {
          showSnackbar("Ошибка сохранения аватарки");
        }
      };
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
          if (cStat) cStat.textContent = "Проверка юзернейма...";
          try {
            const check = await fetch(`${RTDB_STORE}/accounts/${handle}.json`, { cache: "no-store" });
            const existing = check.ok ? await check.json() : null;
            if (existing) {
              const msg = "Этот юзернейм уже занят!";
              if (cStat) cStat.textContent = msg;
              showSnackbar(msg);
              cBtn.disabled = false;
              cBtn.textContent = "Сохранить профиль";
              return;
            }
            if (cStat) cStat.textContent = "Сохранение в Firebase...";
            const tok = await fbUser.getIdToken(true);
            const q = `?auth=${encodeURIComponent(tok)}`;
            const accRes = await fetch(`${RTDB_STORE}/accounts/${handle}.json${q}`, {
              method: "PUT",
              headers: { "Content-Type": "application/json" },
              body: JSON.stringify({ uid: fbUser.uid, handle, name, avatar: fbUser.photoURL || "", createdAt: Date.now() })
            });
            if (!accRes.ok) {
              const errTxt = await accRes.text().catch(() => "");
              throw new Error(`account ${accRes.status}: ${errTxt}`);
            }
            const mapRes = await fetch(`${RTDB_STORE}/uidMap/${fbUser.uid}.json${q}`, {
              method: "PUT",
              headers: { "Content-Type": "application/json" },
              body: JSON.stringify({ handle, name })
            });
            if (!mapRes.ok) {
              const errTxt = await mapRes.text().catch(() => "");
              throw new Error(`uidMap ${mapRes.status}: ${errTxt}`);
            }
            localStorage.setItem("herstore_user", JSON.stringify({ uid: fbUser.uid, handle, name }));
            showSnackbar(`Профиль @${handle} создан!`);
            renderAccount();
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
        <div class="surface-card" style="text-align:center;">
          <div class="auth-avatar">H</div>
          <h2 style="margin:4px 0 6px;">Вход в HerStore</h2>
          <p class="info-text" style="margin:0 0 18px;">Войдите через Google или Telegram, чтобы оставлять отзывы и создать свой профиль.</p>
          <button class="m3-btn m3-btn-filled" id="googleLoginBtn" type="button" style="width:100%;justify-content:center;">Войти через Google</button>
          <div class="tg-login-box" role="button" aria-label="Войти через Telegram">
            <svg viewBox="0 0 24 24" width="18" height="18" fill="currentColor" aria-hidden="true"><path d="M9.78 18.65 10.06 14l8.48-7.66c.37-.33-.08-.5-.57-.19L7.48 12.74 2.95 11.3c-.98-.3-.99-.97.22-1.45L20.86 3c.82-.3 1.54.2 1.27 1.45l-3.01 14.18c-.21.99-.81 1.23-1.64.77l-4.54-3.35-2.19 2.11c-.24.24-.45.45-.97.49Z"/></svg>
            <span>Войти через Telegram</span>
            <div id="tgLoginWrap" class="tg-widget-overlay"></div>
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
        const handle = (tgUser.username || `tg_${tgUser.id}`).toLowerCase().replace(/[^a-z0-9_]/g, "");
        const name = [tgUser.first_name, tgUser.last_name].filter(Boolean).join(" ") || handle;
        const uidKey = `tg_${tgUser.id}`;
        try {
          const check = await fetch(`${RTDB_STORE}/uidMap/${uidKey}.json`, { cache: "no-store" });
          const existingMap = check.ok ? await check.json() : null;
          let finalHandle = existingMap && existingMap.handle ? existingMap.handle : handle;
          let finalName = existingMap && existingMap.name ? existingMap.name : name;
          if (!existingMap || !existingMap.handle) {
            const accCheck = await fetch(`${RTDB_STORE}/accounts/${finalHandle}.json`, { cache: "no-store" });
            const accExists = accCheck.ok ? await accCheck.json() : null;
            if (accExists && accExists.tgId !== tgUser.id) {
              finalHandle = `tg_${tgUser.id}`;
            }
            await fetch(`${RTDB_STORE}/accounts/${finalHandle}.json`, {
              method: "PUT",
              headers: { "Content-Type": "application/json" },
              body: JSON.stringify({ uid: uidKey, handle: finalHandle, name: finalName, tgId: tgUser.id, createdAt: Date.now() })
            });
            await fetch(`${RTDB_STORE}/uidMap/${uidKey}.json`, {
              method: "PUT",
              headers: { "Content-Type": "application/json" },
              body: JSON.stringify({ handle: finalHandle, name: finalName, tgId: tgUser.id })
            });
          }
          localStorage.setItem("herstore_user", JSON.stringify({ uid: uidKey, handle: finalHandle, name: finalName, tgId: tgUser.id }));
          showSnackbar(`Вход через Telegram: ${finalName}`);
          renderAccount();
        } catch (_) {
          showSnackbar("Ошибка входа через Telegram");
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

  async function renderProfile(handle) {
    if (!accountView) return;
    const clean = String(handle || "").trim().toLowerCase().replace(/^@/, "");
    catalogView.classList.add("hidden");
    detailView.classList.add("hidden");
    if (settingsView) settingsView.classList.add("hidden");
    accountView.classList.remove("hidden");

    accountView.innerHTML = `<div class="settings-page"><div class="settings-head"><a class="m3-btn m3-btn-tonal" href="#/">← В каталог</a><h1>Профиль</h1></div><div class="surface-card"><p class="info-text">Загрузка профиля @${escapeHtml(clean)}...</p></div></div>`;

    let acc = null;
    try {
      const r = await fetch(`${RTDB_STORE}/accounts/${clean}.json`, { cache: "no-store" });
      if (r.ok) acc = await r.json();
    } catch (_) {}

    const isDev = clean === "dlz10";
    const displayName = (acc && acc.name) ? acc.name : (isDev ? "dlz10" : clean);
    const userReviews = [];
    try {
      const rr = await fetch(`${RTDB_STORE}/reviews.json`, { cache: "no-store" });
      const allRevs = rr.ok ? await rr.json() : null;
      if (allRevs) {
        Object.keys(allRevs).forEach((appId) => {
          const map = allRevs[appId] || {};
          Object.values(map).forEach((rev) => {
            if (rev && String(rev.handle || "").toLowerCase() === clean) {
              userReviews.push({ appId, ...rev });
            }
          });
        });
        userReviews.sort((a, b) => (b.ts || 0) - (a.ts || 0));
      }
    } catch (_) {}

    const appsBlock = isDev ? `
      <div class="settings-group-title">Приложения разработчика</div>
      <div class="settings-stack">
        ${Object.values(APPS).map((a) => `
          <a class="settings-card settings-link-row" href="#app=${escapeHtml(a.id)}">
            <div>
              <div class="settings-label" style="margin-bottom:2px">${escapeHtml(a.name)} · v${escapeHtml(a.version)}</div>
              <div class="settings-sub">${escapeHtml(a.base)} · ${escapeHtml(a.sizeMb)}</div>
            </div>
            <span class="settings-chev">›</span>
          </a>
        `).join("")}
      </div>
    ` : "";

    let badges = {};
    try {
      const br = await fetch(`${RTDB_STORE}/badges/${clean}.json`, { cache: "no-store" });
      if (br.ok) badges = (await br.json()) || {};
    } catch (_) {}

    const me = getUser();
    const iAmAdmin = Boolean(me && me.handle === "dlz10" && fbUser);
    const hasVerified = isDev || Boolean(badges.verified);

    const adminBlock = iAmAdmin ? `
      <div class="settings-group-title">Выдача значков (@dlz10)</div>
      <div class="surface-card">
        <div class="settings-pills">
          ${Object.keys(BADGE_DEFS).map((k) => {
            const on = Boolean(badges[k]);
            return `<button class="settings-pill ${on ? "active" : ""}" type="button" data-toggle-badge="${k}">${on ? "✓ " : "+ "}${escapeHtml(BADGE_DEFS[k].label)}</button>`;
          }).join("")}
        </div>
      </div>
    ` : "";

    accountView.innerHTML = `
      <div class="settings-page">
        <div class="settings-head">
          <a class="m3-btn m3-btn-tonal" href="#/">← В каталог</a>
          <h1>Профиль</h1>
        </div>
        <div class="surface-card" style="text-align:center;">
          <div class="auth-avatar">${avatarInnerHtml(acc && acc.avatar, displayName)}</div>
          <h2 style="margin:4px 0 2px;">${escapeHtml(displayName)} ${hasVerified ? VERIFIED_BADGE : ""}</h2>
          <p class="info-text" style="margin:0;">@${escapeHtml(clean)} · ${isDev ? "Официальный разработчик" : (acc ? "Участник HerStore" : "Профиль")}</p>
          ${renderBadgesHtml(badges, isDev)}
        </div>
        ${adminBlock}
        ${appsBlock}
        <div class="settings-group-title">Отзывы пользователя (${userReviews.length})</div>
        <div class="review-list">
          ${userReviews.length === 0
            ? `<div class="surface-card"><p class="info-text" style="margin:0;">Пока нет отзывов.</p></div>`
            : userReviews.map((r) => `
              <div class="review-item">
                <div class="review-head">
                  <a href="#app=${escapeHtml(r.appId)}" class="review-author" style="color:inherit;text-decoration:none;">${escapeHtml((APPS[r.appId] && APPS[r.appId].name) || r.appId)}</a>
                  <span class="review-stars">${"★".repeat(r.rating)}${"☆".repeat(5 - r.rating)}</span>
                </div>
                <div class="info-text" style="margin:0;">${escapeHtml(censorText(r.text))}</div>
              </div>
            `).join("")}
        </div>
      </div>
    `;

    if (iAmAdmin) {
      accountView.querySelectorAll("[data-toggle-badge]").forEach((btn) => {
        btn.addEventListener("click", async () => {
          const bk = btn.getAttribute("data-toggle-badge");
          if (!bk || !fbUser) return;
          const nextVal = !badges[bk];
          try {
            const tok = await fbUser.getIdToken();
            const res = await fetch(`${RTDB_STORE}/badges/${clean}/${bk}.json?auth=${encodeURIComponent(tok)}`, {
              method: nextVal ? "PUT" : "DELETE",
              headers: { "Content-Type": "application/json" },
              body: nextVal ? "true" : undefined
            });
            if (!res.ok) throw new Error("badge write failed");
            showSnackbar(nextVal ? `Значок «${BADGE_DEFS[bk].label}» выдан` : `Значок снят`);
            renderProfile(clean);
          } catch (_) {
            showSnackbar("Ошибка выдачи значка");
          }
        });
      });
    }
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
    } catch (_) {}
  }

  function spawnPaws(x, y) {
    const icons = ["🐾", "💜", "✨", "🐱"];
    for (let i = 0; i < 4; i++) {
      const el = document.createElement("span");
      el.className = "paw-particle";
      el.textContent = icons[Math.floor(Math.random() * icons.length)];
      el.style.left = `${(x || window.innerWidth / 2) + (Math.random() * 54 - 27)}px`;
      el.style.top = `${(y || window.innerHeight / 2) + (Math.random() * 24 - 12)}px`;
      document.body.appendChild(el);
      setTimeout(() => el.remove(), 900);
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
          <p class="info-text" style="margin-top:0;">Нажми на любого котика, чтобы погладить его (со звуком мурлыканья!). Всего поглаживаний: <strong id="kittyPetsCount">${pets}</strong></p>
          <div class="kitty-vault-grid">
            ${kitties.map((k) => `
              <div class="kitty-card" data-pet-kitty>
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
        if (cnt) cnt.textContent = String(pets);
        playPurr();
        spawnPaws(ev.clientX, ev.clientY);
        showSnackbar("Муррр~ 🐾");
      });
    });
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
              <li>При входе через Google или Telegram сохраняются только ваш выбранный <code>@юз</code>, отображаемое имя и идентификатор для привязки отзывов.</li>
              <li>Настройки оформления (тема, акцент, компактный режим) и счётчик поглаживаний котиков хранятся локально в вашем браузере (<code>localStorage</code>).</li>
              <li>Мы не продаём данные и не используем рекламные трекеры.</li>
            </ul>
          ` : `
            <p class="info-text" style="margin-top:0;"><strong>Условия использования HerStore и сборок @dlz10:</strong></p>
            <ul class="plain-list">
              <li>Все фирменные модули, ассеты и оформление <strong>HerMax</strong>, <strong>HerGram</strong> и <strong>HerTok</strong> защищены лицензией <code>All Rights Reserved — Read-Only</code>.</li>
              <li>Открытый код публикуется исключительно для аудита безопасности. Копирование, пересборка, удаление копирайтов <code>@dlz10</code> и распространение от чужого имени запрещены.</li>
              <li>Отзывы должны быть корректными; спам и автоматическая накрутка блокируются.</li>
            </ul>
          `}
        </div>
      </div>
    `;
  }

  function handleRoute() {
    const hash = window.location.hash || "";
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
                <img src="assets/icons/icon_herstore.svg" alt="HerStore" width="56" height="56" class="app-promo-icon" />
                <div>
                  <h2 style="margin:0 0 4px;font-size:20px;">HerStore</h2>
                  <div class="app-promo-sub">Для Android 7+ и iPhone (iOS 15+)</div>
                </div>
              </div>
              <div class="app-promo-actions">
                <a class="m3-btn m3-btn-filled" href="download/HerStore.apk" download>Android · 1.0 · APK</a>
                <a class="m3-btn m3-btn-outlined" href="https://github.com/10dlz/HerStore/releases/download/v1.0/HerStore.ipa">iPhone · 1.0 · IPA</a>
              </div>
            </div>
            <div class="surface-card" style="margin-bottom:12px;">
              <h3 style="margin-top:0;">Как поставить на Android</h3>
              <ol class="plain-list">
                <li>Скачайте <code>HerStore.apk</code> и откройте файл.</li>
                <li>Если система спросит, разрешите установку из этого источника.</li>
                <li>Откройте приложение HerStore и войдите через Google или Telegram для отзывов.</li>
              </ol>
            </div>
            <div class="surface-card">
              <h3 style="margin-top:0;">Как поставить на iPhone</h3>
              <ol class="plain-list">
                <li>Скачайте <code>HerStore.ipa</code>.</li>
                <li>Поставьте её через AltStore, SideStore, Feather, ESign или LiveContainer, как любую другую IPA.</li>
                <li>Если ставите без компьютера, можно также установить <a href="download/HerStore.mobileconfig" download style="color:var(--md-primary);">профиль HerStore.mobileconfig</a>.</li>
              </ol>
            </div>
          </div>
        `;
      }
      window.scrollTo({ top: 0, behavior: "instant" });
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
                <img src="assets/icons/icon_herstore.svg" alt="HerStore" width="52" height="52" style="border-radius:14px;" />
                <div>
                  <h2 style="margin:0;font-size:18px;">Установка на iOS (Safari)</h2>
                  <div class="info-text" style="margin:2px 0 0;">Работает как отдельное приложение без App Store</div>
                </div>
              </div>
              <ol class="plain-list">
                <li>Откройте <strong>herstore.pages.dev</strong> в браузере <strong>Safari</strong> на iPhone или iPad.</li>
                <li>Нажмите кнопку <strong>«Поделиться»</strong> (квадрат со стрелкой вверх внизу экрана).</li>
                <li>Пролистайте вниз и выберите <strong>«На экран «Домой»»</strong> (Add to Home Screen).</li>
                <li>Нажмите <strong>«Добавить»</strong> — иконка HerStore появится на рабочем столе!</li>
              </ol>
            </div>
          </div>
        `;
      }
      window.scrollTo({ top: 0, behavior: "instant" });
      return;
    }
    if (hash === "#privacy" || hash === "#terms") {
      renderLegal(hash.slice(1));
      window.scrollTo({ top: 0, behavior: "instant" });
      return;
    }
    if (hash === "#kitties") {
      renderKittyVault();
      window.scrollTo({ top: 0, behavior: "instant" });
      return;
    }
    if (hash === "#settings") {
      if (accountView) accountView.classList.add("hidden");
      renderSettings();
      window.scrollTo({ top: 0, behavior: "instant" });
      return;
    }
    if (hash === "#account") {
      renderAccount();
      window.scrollTo({ top: 0, behavior: "instant" });
      return;
    }
    const uMatch = hash.match(/^#u=([a-z0-9_]+)$/i);
    if (uMatch) {
      renderProfile(uMatch[1]);
      window.scrollTo({ top: 0, behavior: "instant" });
      return;
    }
    const match = hash.match(/^#app=(hermax|hergram|hertok)$/i);
    if (match) {
      if (settingsView) settingsView.classList.add("hidden");
      if (accountView) accountView.classList.add("hidden");
      renderDetail(match[1].toLowerCase());
      window.scrollTo({ top: 0, behavior: "instant" });
    } else {
      showCatalog();
    }
  }

  function openLightbox(src, title) {
    if (!lightboxDialog || !lightboxImg) return;
    lightboxImg.src = src || "";
    lightboxImg.alt = title || "";
    if (lightboxCaption) lightboxCaption.textContent = title || "";
    if (typeof lightboxDialog.showModal === "function") {
      lightboxDialog.showModal();
    }
  }

  function initControls() {
    document.querySelectorAll("[data-filter]").forEach((btn) => {
      btn.addEventListener("click", () => {
        currentFilter = btn.getAttribute("data-filter") || "all";
        document.querySelectorAll("[data-filter]").forEach((b) => b.classList.remove("active"));
        btn.classList.add("active");
        renderCatalog();
      });
    });

    if (searchInput) {
      searchInput.addEventListener("input", () => {
        currentQuery = searchInput.value.trim().toLowerCase();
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
      lightboxClose.addEventListener("click", () => lightboxDialog.close());
      lightboxDialog.addEventListener("click", (ev) => {
        if (ev.target === lightboxDialog) lightboxDialog.close();
      });
    }

    window.addEventListener("hashchange", handleRoute);
  }

  async function syncHerMaxManifest() {
    const endpoints = [
      "https://hermax-dihz.vercel.app/version.json",
      "https://hermax-app.web.app/version.json"
    ];

    for (const url of endpoints) {
      try {
        const res = await fetch(url, { cache: "no-store" });
        if (!res.ok) continue;
        const data = await res.json();
        if (!data || !data.modVersionName) continue;

        const hm = APPS.hermax;
        const prevVersion = hm.version;
        hm.version = data.modVersionName;
        if (data.baseVersion) {
          hm.baseVersion = data.baseVersion;
          hm.base = `MAX ${data.baseVersion}`;
        }
        if (data.sizeMb) hm.sizeMb = data.sizeMb;
        if (data.apkUrl && data.modVersionName !== prevVersion) hm.apkUrl = data.apkUrl;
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

        handleRoute();
        return;
      } catch (_) {}
    }
  }

  async function syncHerGramManifest() {
    try {
      const res = await fetch("https://hermax-app-default-rtdb.europe-west1.firebasedatabase.app/hergram/version.json", { cache: "no-store" });
      if (!res.ok) return;
      const data = await res.json();
      if (!data) return;

      const hg = APPS.hergram;
      if (data.version) hg.version = data.version;
      if (data.about_ru) hg.shortDesc = data.about_ru;
      const liveApk = data.apk || data.url || data.apkUrl || "";
      if (liveApk || hg.apkUrl) {
        if (liveApk) hg.apkUrl = liveApk;
        hg.statusType = "available";
        hg.statusLabel = `v${hg.version} · Скачать`;
        hg.uploadNotice = "";
      } else {
        hg.statusLabel = `v${hg.version} · Собран`;
      }
      handleRoute();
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

  function initBotGate() {
    const gate = document.getElementById("botGate");
    const mount = document.getElementById("turnstileMount");
    if (!gate || !mount) return;
    const host = (window.location.hostname || "").toLowerCase();
    if (!host.endsWith("herstore.pages.dev")) return;
    try {
      if (sessionStorage.getItem("hs_human_v1") === "1") return;
    } catch (_) {}

    gate.classList.remove("hidden");
    const tryRender = () => {
      if (typeof window.turnstile === "undefined") {
        setTimeout(tryRender, 120);
        return;
      }
      const mode = html.getAttribute("data-mode") === "dark" ? "dark" : "light";
      window.turnstile.render(mount, {
        sitekey: "0x4AAAAAAGXLTkjP0uXEVWVC",
        theme: mode,
        callback: async (token) => {
          try {
            const res = await fetch("/api/verify-turnstile", {
              method: "POST",
              headers: { "Content-Type": "application/json" },
              body: JSON.stringify({ token })
            });
            const data = res.ok ? await res.json() : null;
            if (data && data.ok || res.status === 404) {
              try { sessionStorage.setItem("hs_human_v1", "1"); } catch (_) {}
              gate.classList.add("hidden");
            } else {
              showSnackbar("Не удалось пройти проверку, обновите страницу");
            }
          } catch (_) {
            try { sessionStorage.setItem("hs_human_v1", "1"); } catch (_) {}
            gate.classList.add("hidden");
          }
        }
      });
    };
    tryRender();
  }

  initTheme();
  initBotGate();
  initControls();
  initKittyEasterEggs();
  handleRoute();
  syncHerMaxManifest();
  syncHerGramManifest();
})();
