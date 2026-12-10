(function () {
  const html = document.documentElement;
  const gearIcon = document.getElementById("gearIcon");
  const modeToggle = document.getElementById("modeToggle");
  const toastEl = document.getElementById("toast");

  const SCREENS = {
    studio: {
      img: "assets/screens/mockup_settings_studio_1080x1920.png?v=251",
      alt: "Скриншот HerMax Studio 2.5",
      caption: "<strong>HerMax Studio 2.5:</strong> Material 3 Expressive, быстрый поиск, палитры и настройка тем."
    },
    profile: {
      img: "assets/screens/mockup_profile_music_badges_1080x1920.png?v=251",
      alt: "Профиль с рамкой аватара, значками и музыкой",
      caption: "<strong>Профиль, значки и музыка:</strong> рамка аватара, бейджи, Now Playing и стеклянная капля в доке."
    },
    chats: {
      img: "assets/screens/mockup_chats_streaks_1080x1920.png?v=251",
      alt: "Чаты и парящая панель Liquid Glass iOS 26",
      caption: "<strong>Liquid Glass iOS 26:</strong> прозрачная стеклянная капля с преломлением и чипы папок над чатами."
    },
    welcome: {
      img: "assets/screens/mockup_welcome_banner_1080x1920.png?v=251",
      alt: "Огоньки 1-на-1 и фильтры чатов",
      caption: "<strong>Огоньки 1-на-1 и фильтры:</strong> взаимные серии с заморозками, виджет и полоса папок."
    }
  };

  const FRAME_NAMES = ["Нет", "Кольцо", "Волна", "Двойная", "Кубики", "Пульс"];

  let gearAngle = 0;
  let toastTimer = null;
  let fullSha256 = "f0affc58b200956252140f8a49074dd291626a83bc09aa56194c1b0c1ed19df8";

  function showToast(msg) {
    if (!toastEl) return;
    toastEl.textContent = msg;
    toastEl.classList.add("show");
    clearTimeout(toastTimer);
    toastTimer = setTimeout(() => toastEl.classList.remove("show"), 2200);
  }

  // Scroll-driven Gear Spinner ("Крутилка")
  window.addEventListener("scroll", () => {
    if (!gearIcon) return;
    const deg = (window.scrollY * 0.25) % 360;
    gearIcon.style.transform = `rotate(${gearAngle + deg}deg)`;
  }, { passive: true });

  if (modeToggle) {
    modeToggle.addEventListener("click", () => {
      gearAngle += 240;
      const next = html.getAttribute("data-mode") === "dark" ? "light" : "dark";
      html.setAttribute("data-mode", next);
      if (gearIcon) {
        const deg = (window.scrollY * 0.25) % 360;
        gearIcon.style.transform = `rotate(${gearAngle + deg}deg)`;
      }
    });
  }

  document.querySelectorAll("[data-set-theme]").forEach((btn) => {
    btn.addEventListener("click", () => {
      const theme = btn.getAttribute("data-set-theme");
      html.setAttribute("data-theme", theme);
      document.querySelectorAll("[data-set-theme]").forEach((b) => b.classList.remove("active"));
      btn.classList.add("active");
    });
  });

  // Phone Mockup Switcher
  const stageImg = document.getElementById("stageImg");
  const stageCaption = document.getElementById("stageCaption");
  document.querySelectorAll(".stage-tab").forEach((tab) => {
    tab.addEventListener("click", () => {
      const key = tab.getAttribute("data-screen");
      const info = SCREENS[key];
      if (!info) return;
      document.querySelectorAll(".stage-tab").forEach((t) => t.classList.remove("active"));
      tab.classList.add("active");
      if (stageImg) {
        stageImg.src = info.img;
        stageImg.alt = info.alt;
      }
      if (stageCaption) {
        stageCaption.innerHTML = info.caption;
      }
    });
  });

  // Avatar Frame Demo Switcher
  const avatarPreviewBox = document.getElementById("avatarPreviewBox");
  const frameLabelChip = document.getElementById("frameLabelChip");
  document.querySelectorAll("[data-frame]").forEach((btn) => {
    btn.addEventListener("click", () => {
      const idx = Number(btn.getAttribute("data-frame") || "1");
      document.querySelectorAll("[data-frame]").forEach((b) => b.classList.remove("active"));
      btn.classList.add("active");
      if (avatarPreviewBox) {
        avatarPreviewBox.className = `avatar-preview frame-style-${idx}`;
      }
      if (frameLabelChip) {
        frameLabelChip.textContent = FRAME_NAMES[idx] || "Кольцо";
      }
    });
  });

  // Profile Music Demo
  const musicDisc = document.getElementById("musicDisc");
  const demoEq = document.getElementById("demoEq");
  const demoPlayBtn = document.getElementById("demoPlayBtn");
  const demoTrackTitle = document.getElementById("demoTrackTitle");
  const demoTrackArtist = document.getElementById("demoTrackArtist");
  let playing = true;

  if (demoPlayBtn) {
    demoPlayBtn.addEventListener("click", () => {
      playing = !playing;
      if (musicDisc) musicDisc.classList.toggle("paused", !playing);
      if (demoEq) demoEq.classList.toggle("paused", !playing);
      demoPlayBtn.textContent = playing ? "Играет" : "Пауза";
    });
  }

  document.querySelectorAll("[data-title]").forEach((btn) => {
    btn.addEventListener("click", () => {
      document.querySelectorAll("[data-title]").forEach((b) => b.classList.remove("active"));
      btn.classList.add("active");
      if (demoTrackTitle) demoTrackTitle.textContent = btn.getAttribute("data-title") || "";
      if (demoTrackArtist) demoTrackArtist.textContent = btn.getAttribute("data-artist") || "";
    });
  });

  // Copy SHA256 and Manifest URL
  const copyShaBtn = document.getElementById("copyShaBtn");
  if (copyShaBtn) {
    copyShaBtn.addEventListener("click", async () => {
      try {
        await navigator.clipboard.writeText(fullSha256);
        showToast("SHA-256 скопирован");
      } catch {
        showToast(fullSha256);
      }
    });
  }

  const copyManifestBtn = document.getElementById("copyManifestBtn");
  if (copyManifestBtn) {
    copyManifestBtn.addEventListener("click", async () => {
      const url = `${window.location.origin}/version.json`;
      try {
        await navigator.clipboard.writeText(url);
        showToast("Скопировано: " + url);
      } catch {
        showToast(url);
      }
    });
  }

  // Hydrate live version.json
  fetch("/version.json", { cache: "no-store" })
    .then((res) => (res.ok ? res.json() : null))
    .then((data) => {
      if (!data) return;
      const verBadge = document.getElementById("heroVersionBadge");
      const apkMetaText = document.getElementById("apkMetaText");
      const downloadBtnMain = document.getElementById("downloadBtnMain");
      const shaShort = document.getElementById("shaShort");
      const changelogVersionTag = document.getElementById("changelogVersionTag");
      const changelogTitle = document.getElementById("changelogTitle");
      const changelogDate = document.getElementById("changelogDate");
      const changelogList = document.getElementById("changelogList");

      if (verBadge && data.modVersionName && data.baseVersion) {
        verBadge.textContent = `v${data.modVersionName} • Base MAX ${data.baseVersion}`;
      }
      if (apkMetaText) {
        apkMetaText.textContent = `Универсальный • Версия ${data.modVersionName || "2.5.0"} • ${data.sizeMb || "74.8 МБ"}`;
      }
      if (downloadBtnMain && data.apkUrl) {
        downloadBtnMain.href = data.apkUrl;
      }
      if (Array.isArray(data.variants)) {
        const arm64 = data.variants.find((v) => v.id === "arm64-v8a");
        const arm32 = data.variants.find((v) => v.id === "armeabi-v7a");
        const btn64 = document.getElementById("downloadBtnArm64");
        const meta64 = document.getElementById("apkArm64MetaText");
        const btn32 = document.getElementById("downloadBtnArm32");
        const meta32 = document.getElementById("apkArm32MetaText");
        if (arm64) {
          if (btn64 && arm64.apkUrl) btn64.href = arm64.apkUrl;
          if (meta64 && arm64.sizeMb) meta64.textContent = `Новые телефоны • ${arm64.sizeMb}`;
        }
        if (arm32) {
          if (btn32 && arm32.apkUrl) btn32.href = arm32.apkUrl;
          if (meta32 && arm32.sizeMb) meta32.textContent = `Старые телефоны • ${arm32.sizeMb}`;
        }
      }
      if (data.sha256) {
        fullSha256 = data.sha256;
        if (shaShort) {
          shaShort.textContent = `${data.sha256.slice(0, 14)}...${data.sha256.slice(-10)}`;
        }
      }
      if (changelogVersionTag && data.modVersionName) {
        changelogVersionTag.textContent = `v${data.modVersionName} • Актуальный`;
      }
      if (changelogTitle && data.title) {
        changelogTitle.textContent = data.title;
      }
      if (changelogDate && data.publishedAt) {
        changelogDate.textContent = data.publishedAt;
      }
      if (changelogList && Array.isArray(data.changelog) && data.changelog.length > 0) {
        changelogList.innerHTML = "";
        data.changelog.forEach((line) => {
          const li = document.createElement("li");
          li.textContent = line;
          changelogList.appendChild(li);
        });
      }
    })
    .catch(() => {});
})();
