/* HerStore UI layer: themed icons, motion, ripples, indicators, gallery */
(function () {
  "use strict";

  const html = document.documentElement;
  const reducedQuery = window.matchMedia ? window.matchMedia("(prefers-reduced-motion: reduce)") : null;
  const finePointer = window.matchMedia ? window.matchMedia("(hover: hover) and (pointer: fine)") : null;

  const COOKIE = "M54,23.2 C58.3,23.2 60.4,26.1 63.5,27.0 C66.8,28.0 69.8,26.6 72.8,29.1 C75.7,31.6 74.6,34.9 76.7,37.8 C78.7,40.6 82.0,41.6 83.2,45.2 C84.3,48.7 81.9,51.0 81.9,54.0 C81.9,57.0 84.3,59.3 83.2,62.8 C82.0,66.4 78.7,67.4 76.7,70.2 C74.6,73.1 75.7,76.4 72.8,78.9 C69.8,81.4 66.8,80.0 63.5,81.0 C60.4,81.9 58.3,84.8 54,84.8 C49.7,84.8 47.6,81.9 44.5,81.0 C41.2,80.0 38.2,81.4 35.2,78.9 C32.3,76.4 33.4,73.1 31.3,70.2 C29.3,67.4 26.0,66.4 24.8,62.8 C23.7,59.3 26.1,57.0 26.1,54.0 C26.1,51.0 23.7,48.7 24.8,45.2 C26.0,41.6 29.3,40.6 31.3,37.8 C33.4,34.9 32.3,31.6 35.2,29.1 C38.2,26.6 41.2,28.0 44.5,27.0 C47.6,26.1 49.7,23.2 54,23.2 Z";
  const ICONS = {
    herstore: { cookie: COOKIE, glyph: "M44,41 h6 a3,3 0 0,1 3,3 v6 a3,3 0 0,1 -3,3 h-6 a3,3 0 0,1 -3,-3 v-6 a3,3 0 0,1 3,-3 Z M58,41 h6 a3,3 0 0,1 3,3 v6 a3,3 0 0,1 -3,3 h-6 a3,3 0 0,1 -3,-3 v-6 a3,3 0 0,1 3,-3 Z M44,55 h6 a3,3 0 0,1 3,3 v6 a3,3 0 0,1 -3,3 h-6 a3,3 0 0,1 -3,-3 v-6 a3,3 0 0,1 3,-3 Z M58,55 h6 a3,3 0 0,1 3,3 v6 a3,3 0 0,1 -3,3 h-6 a3,3 0 0,1 -3,-3 v-6 a3,3 0 0,1 3,-3 Z" },
    hermax: { cookie: COOKIE, glyph: "M40.5,41.5 a3,3 0 0,1 3,3 v6.2 h21 v-6.2 a3,3 0 0,1 6,0 v19 a3,3 0 0,1 -6,0 v-6.8 h-21 v6.8 a3,3 0 0,1 -6,0 v-19 a3,3 0 0,1 3,-3 Z" },
    "hermax-pc": { cookie: COOKIE, glyph: "M35,38 h38 a3.5,3.5 0 0,1 3.5,3.5 v21 a3.5,3.5 0 0,1 -3.5,3.5 h-15 v4 h7 a2,2 0 0,1 0,4 h-22 a2,2 0 0,1 0,-4 h7 v-4 h-15 a3.5,3.5 0 0,1 -3.5,-3.5 v-21 a3.5,3.5 0 0,1 3.5,-3.5 Z M39.5,42.5 v19 h29 v-19 Z M47.5,45.5 h3 v4.5 h7 v-4.5 h3 v13 h-3 v-5.2 h-7 v5.2 h-3 Z" },
    hergram: { cookie: COOKIE, glyph: "M66.8,41.2 L40.2,51.2 C39.1,51.6 39.2,53.2 40.3,53.5 L51.1,56.9 L54.5,67.7 C54.8,68.8 56.4,68.9 56.8,67.8 L66.8,41.2 Z" },
    hertok: { cookie: "M54.00,23.20 L55.59,23.67 L57.05,24.97 L58.31,26.76 L59.40,28.60 L60.42,30.06 L61.53,30.84 L62.88,30.86 L64.56,30.28 L66.52,29.43 L68.59,28.72 L70.54,28.53 L72.10,29.08 L73.11,30.40 L73.53,32.31 L73.50,34.50 L73.30,36.63 L73.26,38.40 L73.70,39.68 L74.79,40.50 L76.49,41.02 L78.57,41.48 L80.67,42.13 L82.35,43.12 L83.29,44.48 L83.33,46.14 L82.55,47.93 L81.24,49.69 L79.82,51.29 L78.75,52.70 L78.35,54.00 L78.75,55.30 L79.82,56.71 L81.24,58.31 L82.55,60.07 L83.33,61.86 L83.29,63.52 L82.35,64.88 L80.67,65.87 L78.57,66.52 L76.49,66.98 L74.79,67.50 L73.70,68.32 L73.26,69.60 L73.30,71.37 L73.50,73.50 L73.53,75.69 L73.11,77.60 L72.10,78.92 L70.54,79.47 L68.59,79.28 L66.52,78.57 L64.56,77.72 L62.88,77.14 L61.53,77.16 L60.42,77.94 L59.40,79.40 L58.31,81.24 L57.05,83.03 L55.59,84.33 L54.00,84.80 L52.41,84.33 L50.95,83.03 L49.69,81.24 L48.60,79.40 L47.58,77.94 L46.47,77.16 L45.12,77.14 L43.44,77.72 L41.48,78.57 L39.41,79.28 L37.46,79.47 L35.90,78.92 L34.89,77.60 L34.47,75.69 L34.50,73.50 L34.70,71.37 L34.74,69.60 L34.30,68.32 L33.21,67.50 L31.51,66.98 L29.43,66.52 L27.33,65.87 L25.65,64.88 L24.71,63.52 L24.67,61.86 L25.45,60.07 L26.76,58.31 L28.18,56.71 L29.25,55.30 L29.65,54.00 L29.25,52.70 L28.18,51.29 L26.76,49.69 L25.45,47.93 L24.67,46.14 L24.71,44.48 L25.65,43.12 L27.33,42.13 L29.43,41.48 L31.51,41.02 L33.21,40.50 L34.30,39.68 L34.74,38.40 L34.70,36.63 L34.50,34.50 L34.47,32.31 L34.89,30.40 L35.90,29.08 L37.46,28.53 L39.41,28.72 L41.48,29.43 L43.44,30.28 L45.12,30.86 L46.47,30.84 L47.58,30.06 L48.60,28.60 L49.69,26.76 L50.95,24.97 L52.41,23.67 Z", glyph: "M57.00,63.00 L56.86,64.25 L56.46,65.46 L55.79,66.60 L54.89,67.63 L53.79,68.52 L52.50,69.24 L51.08,69.77 L49.56,70.09 L48.00,70.20 L46.44,70.09 L44.92,69.77 L43.50,69.24 L42.21,68.52 L41.11,67.63 L40.21,66.60 L39.54,65.46 L39.14,64.25 L39.00,63.00 L39.14,61.75 L39.54,60.54 L40.21,59.40 L41.11,58.37 L42.21,57.48 L43.50,56.76 L44.92,56.23 L46.44,55.91 L48.00,55.80 L49.56,55.91 L51.08,56.23 L52.50,56.76 L53.79,57.48 L54.89,58.37 L55.79,59.40 L56.46,60.54 L56.86,61.75 Z M51.60,40.20 L51.65,39.67 L51.81,39.17 L52.06,38.70 L52.39,38.29 L52.80,37.96 L53.27,37.71 L53.77,37.55 L54.30,37.50 L55.35,37.74 L56.37,38.02 L57.36,38.36 L58.33,38.74 L59.27,39.18 L60.18,39.66 L61.07,40.19 L61.92,40.78 L62.76,41.41 L63.56,42.09 L64.33,42.82 L65.08,43.59 L65.80,44.42 L66.50,45.30 L67.16,46.22 L67.80,47.20 L68.54,48.43 L68.45,49.42 L67.99,50.30 L67.22,50.94 L66.27,51.24 L65.28,51.15 L64.40,50.69 L63.76,49.92 L63.74,49.71 L63.28,49.24 L62.82,48.79 L62.36,48.36 L61.91,47.95 L61.45,47.57 L61.00,47.20 L60.55,46.85 L60.10,46.52 L59.65,46.22 L59.21,45.93 L58.76,45.66 L58.32,45.42 L57.88,45.19 L57.44,44.99 L57.00,44.80 L57.00,60.80 L56.79,61.83 L56.21,62.71 L55.33,63.29 L54.30,63.50 L53.27,63.29 L52.39,62.71 L51.81,61.83 L51.60,60.80 Z" },
    hertube: { cookie: COOKIE, glyph: "M47.2,41.6 C45.2,40.4 42.6,41.8 42.6,44.2 L42.6,63.8 C42.6,66.2 45.2,67.6 47.2,66.4 L64.4,56.6 C66.4,55.4 66.4,52.6 64.4,51.4 Z" },
    herlauncher: { cookie: "M83.3,54 C83.3,56.56 76.83,58.03 76.31,59.98 C75.79,61.93 80.65,66.44 79.37,68.65 C78.1,70.86 71.76,68.91 70.33,70.33 C68.91,71.76 70.86,78.1 68.65,79.37 C66.44,80.65 61.93,75.79 59.98,76.31 C58.03,76.83 56.56,83.3 54,83.3 C51.44,83.3 49.97,76.83 48.02,76.31 C46.07,75.79 41.56,80.65 39.35,79.37 C37.14,78.1 39.09,71.76 37.67,70.33 C36.24,68.91 29.9,70.86 28.63,68.65 C27.35,66.44 32.21,61.93 31.69,59.98 C31.17,58.03 24.7,56.56 24.7,54 C24.7,51.44 31.17,49.97 31.69,48.02 C32.21,46.07 27.35,41.56 28.63,39.35 C29.9,37.14 36.24,39.09 37.67,37.67 C39.09,36.24 37.14,29.9 39.35,28.63 C41.56,27.35 46.07,32.21 48.02,31.69 C49.97,31.17 51.44,24.7 54,24.7 C56.56,24.7 58.03,31.17 59.98,31.69 C61.93,32.21 66.44,27.35 68.65,28.63 C70.86,29.9 68.91,36.24 70.33,37.67 C71.76,39.09 78.1,37.14 79.37,39.35 C80.65,41.56 75.79,46.07 76.31,48.02 C76.83,49.97 83.3,51.44 83.3,54 Z", glyph: "M51.8,39.6 Q54,37.8 56.2,39.6 L67.6,49.4 C69.2,50.8 68.3,53.4 66.2,53.4 L64.8,53.4 L64.8,64.8 A3.2,3.2 0 0,1 61.6,68.0 L57.5,68.0 L57.5,59.5 A3.5,3.5 0 0,0 50.5,59.5 L50.5,68.0 L46.4,68.0 A3.2,3.2 0 0,1 43.2,64.8 L43.2,53.4 L41.8,53.4 C39.7,53.4 38.8,50.8 40.4,49.4 Z" }
  };

  function isReduced() {
    return html.classList.contains("reduce-motion") || Boolean(reducedQuery && reducedQuery.matches);
  }

  function iconSvg(id) {
    const icon = ICONS[id] || ICONS.herstore;
    return `<svg viewBox="0 0 108 108" aria-hidden="true" focusable="false"><path class="hs-cookie" d="${icon.cookie}"/><path class="hs-glyph" d="${icon.glyph}"/></svg>`;
  }

  function matchingElements(root, selector) {
    const scope = root || document;
    const found = Array.from(scope.querySelectorAll(selector));
    if (scope instanceof Element && scope.matches(selector)) found.unshift(scope);
    return found;
  }

  function hydrateIcons(root) {
    matchingElements(root, "[data-icon]:not([data-icon-ready])").forEach((el) => {
      el.innerHTML = iconSvg(el.getAttribute("data-icon"));
      el.setAttribute("data-icon-ready", "");
    });
  }

  /* ---------- View transitions ---------- */
  // Runs `update` exactly once. If the browser can't capture a frame soon
  // (background tab, embedded webview), the transition is skipped and the
  // update is applied directly, so navigation and theme changes never stall.
  function runTransition(update, prepare, cleanup) {
    let done = false;
    const run = () => {
      if (done) return;
      done = true;
      update();
    };
    if (typeof document.startViewTransition !== "function" || isReduced() || document.hidden) {
      run();
      return;
    }
    if (prepare) prepare();
    let vt;
    try {
      vt = document.startViewTransition(run);
    } catch (_) {
      if (cleanup) cleanup();
      run();
      return;
    }
    const end = () => {
      clearTimeout(fallback);
      if (cleanup) cleanup();
    };
    const fallback = setTimeout(() => {
      if (done) return;
      try { vt.skipTransition(); } catch (_) {}
      run();
      if (cleanup) cleanup();
    }, 300);
    vt.ready.catch(() => {});
    vt.updateCallbackDone.catch(() => {});
    vt.finished.then(end, end);
  }

  function transition(update) {
    runTransition(update);
  }

  let themeToken = 0;

  function themeTransition(update, x, y) {
    const cx = typeof x === "number" ? x : window.innerWidth / 2;
    const cy = typeof y === "number" ? y : 0;
    const radius = Math.hypot(Math.max(cx, window.innerWidth - cx), Math.max(cy, window.innerHeight - cy));
    let token = 0;
    runTransition(update, () => {
      token = ++themeToken;
      html.style.setProperty("--vt-x", `${cx}px`);
      html.style.setProperty("--vt-y", `${cy}px`);
      html.style.setProperty("--vt-r", `${Math.ceil(radius) + 8}px`);
      html.classList.add("theme-vt");
    }, () => {
      if (token === themeToken) html.classList.remove("theme-vt");
    });
  }

  /* ---------- Ripple ---------- */
  const RIPPLE_SELECTOR = ".m3-btn, .m3-chip, .icon-btn, .tg-chip, .settings-pill, .settings-link-row, .screen-thumb, .star-btn, .kitty-card, .fab-top, .app-card, .mobile-nav-item, .layout-btn";

  function initRipple() {
    document.addEventListener("pointerdown", (ev) => {
      if (ev.button !== 0 || isReduced()) return;
      const host = ev.target.closest(RIPPLE_SELECTOR);
      if (!host || host.disabled || host.getAttribute("aria-disabled") === "true") return;
      if (host.classList.contains("app-card") && ev.target.closest("a, button")) return;
      const rect = host.getBoundingClientRect();
      const x = ev.clientX - rect.left;
      const y = ev.clientY - rect.top;
      const size = Math.hypot(Math.max(x, rect.width - x), Math.max(y, rect.height - y)) * 2;
      const ripple = document.createElement("span");
      ripple.className = "ripple";
      ripple.style.width = ripple.style.height = `${size}px`;
      ripple.style.left = `${x}px`;
      ripple.style.top = `${y}px`;
      host.appendChild(ripple);
      let released = false;
      const release = () => {
        if (released) return;
        released = true;
        clearTimeout(expire);
        ripple.classList.add("is-leaving");
        setTimeout(() => ripple.remove(), 650);
        window.removeEventListener("pointerup", release);
        window.removeEventListener("pointercancel", release);
        window.removeEventListener("blur", release);
      };
      const expire = setTimeout(release, 1800);
      window.addEventListener("pointerup", release);
      window.addEventListener("pointercancel", release);
      window.addEventListener("blur", release);
    }, { passive: true });
  }

  /* ---------- Sliding chip indicators ---------- */
  const lastIndicator = new Map();
  const seenGroups = new WeakSet();

  function syncIndicators() {
    document.querySelectorAll("[data-indicator-group]").forEach((group) => {
      if (!group.offsetParent) return;
      const key = group.getAttribute("data-indicator-group");
      group.querySelectorAll("[role='tab']").forEach((tab) => {
        tab.setAttribute("aria-selected", tab.classList.contains("active") ? "true" : "false");
        tab.tabIndex = tab.classList.contains("active") ? 0 : -1;
      });
      const active = group.querySelector(".active");
      if (!active) {
        group.style.setProperty("--ind-o", "0");
        return;
      }
      const next = { x: active.offsetLeft, y: active.offsetTop, w: active.offsetWidth, h: active.offsetHeight };
      const apply = (p) => {
        group.style.setProperty("--ind-x", `${p.x}px`);
        group.style.setProperty("--ind-y", `${p.y}px`);
        group.style.setProperty("--ind-w", `${p.w}px`);
        group.style.setProperty("--ind-h", `${p.h}px`);
        group.style.setProperty("--ind-o", "1");
      };
      if (!seenGroups.has(group)) {
        seenGroups.add(group);
        group.classList.add("has-indicator", "no-anim");
        apply(group.hasAttribute("data-indicator-reset") ? next : (lastIndicator.get(key) || next));
        void group.offsetWidth;
        group.classList.remove("no-anim");
      }
      apply(next);
      lastIndicator.set(key, next);
    });
  }

  let indicatorFrame = 0;
  function scheduleIndicators() {
    if (indicatorFrame) return;
    indicatorFrame = requestAnimationFrame(() => {
      indicatorFrame = 0;
      syncIndicators();
    });
  }

  /* ---------- Scroll reveal ---------- */
  const revealObserver = "IntersectionObserver" in window
    ? new IntersectionObserver((entries) => {
      entries.forEach((entry) => {
        if (entry.isIntersecting) {
          entry.target.classList.add("is-visible");
          revealObserver.unobserve(entry.target);
        }
      });
    }, { rootMargin: "0px 0px -8% 0px", threshold: 0.06 })
    : null;

  function observeReveals(root) {
    matchingElements(root, ".reveal:not(.is-visible)").forEach((el) => {
      if (revealObserver) revealObserver.observe(el);
      else el.classList.add("is-visible");
    });
  }

  /* Looping decoration only runs while its scene is on screen. */
  const motionScenes = new WeakSet();
  const motionObserver = "IntersectionObserver" in window
    ? new IntersectionObserver((entries) => entries.forEach((entry) => {
      entry.target.classList.toggle("motion-visible", entry.isIntersecting);
    }), { threshold: 0.01 }) : null;

  function observeMotion(root) {
    matchingElements(root, "[data-motion-scene], .kitty-card").forEach((el) => {
      if (motionScenes.has(el)) return;
      motionScenes.add(el);
      el.setAttribute("data-motion-scene", "");
      if (motionObserver) motionObserver.observe(el);
      else el.classList.add("motion-visible");
    });
  }

  function releaseObservers(root) {
    matchingElements(root, "[data-motion-scene], .reveal").forEach((el) => {
      if (motionObserver) motionObserver.unobserve(el);
      if (revealObserver) revealObserver.unobserve(el);
      motionScenes.delete(el);
    });
  }

  /* ---------- Top bar, progress, FAB ---------- */
  let observedDownloadHero=null,downloadObserver=null,downloadFrame=0;
  function updateDownloadDock(){
    downloadFrame=0;
    const detail=document.getElementById('detailView'),hero=detail?.querySelector('.detail-hero-card'),dock=detail?.querySelector('.download-dock');
    if(!dock)return;
    const visible=!detail.classList.contains('hidden')&&hero&&hero.getBoundingClientRect().bottom<=document.getElementById('topBar').getBoundingClientRect().bottom&&!html.classList.contains('keyboard-open');
    dock.classList.toggle('is-visible',Boolean(visible));
    dock.inert=!visible;
  }
  function syncDownload(){
    const hero=document.querySelector('#detailView .detail-hero-card');
    if(hero!==observedDownloadHero){
      downloadObserver?.disconnect();observedDownloadHero=hero;
      if(hero&&'IntersectionObserver' in window){
        downloadObserver=new IntersectionObserver(scheduleDownload,{threshold:[0,1]});
        downloadObserver.observe(hero);
      }
    }
    scheduleDownload();
  }
  function scheduleDownload(){if(!downloadFrame)downloadFrame=requestAnimationFrame(updateDownloadDock);}
  function initScrollChrome() {
    const bar = document.getElementById("topBar");
    const fab = document.getElementById("toTopBtn");
    let frame = 0;
    const update = () => {
      frame = 0;
      const y = window.scrollY || document.documentElement.scrollTop;
      const max = document.documentElement.scrollHeight - window.innerHeight;
      if (bar) {
        bar.classList.toggle("is-scrolled", y > 8);
        bar.style.setProperty("--scroll", max > 0 ? Math.min(1, y / max).toFixed(4) : "0");
      }
      if (fab) fab.classList.toggle("is-visible", y > 640);
      updateDownloadDock();
    };
    window.addEventListener("scroll", () => {
      if (!frame) frame = requestAnimationFrame(update);
    }, { passive: true });
    window.addEventListener("resize", () => {
      update();
      scheduleIndicators();
    });
    window.addEventListener("hashchange", () => requestAnimationFrame(update));
    update();
    if (fab) {
      fab.addEventListener("click", () => {
        window.scrollTo({ top: 0, behavior: isReduced() ? "auto" : "smooth" });
      });
    }
  }

  /* ---------- In-page scroll links & keyboard ---------- */
  function initNavigationHelpers() {
    document.addEventListener("keydown", (ev) => {
      const tab = ev.target.closest && ev.target.closest("[role='tab']");
      if (!tab || !["ArrowLeft", "ArrowRight", "Home", "End"].includes(ev.key)) return;
      const group = tab.closest("[role='tablist']");
      if (!group) return;
      const tabs = Array.from(group.querySelectorAll("[role='tab']:not(:disabled)"));
      const index = tabs.indexOf(tab);
      const nextIndex = ev.key === "Home" ? 0 : ev.key === "End" ? tabs.length - 1 : (index + (ev.key === "ArrowRight" ? 1 : -1) + tabs.length) % tabs.length;
      ev.preventDefault();
      tabs[nextIndex].focus();
      tabs[nextIndex].click();
    });
    document.addEventListener("click", (ev) => {
      const link = ev.target.closest("[data-scroll-to]");
      if (!link) return;
      const target = document.getElementById(link.getAttribute("data-scroll-to"));
      if (!target) return;
      ev.preventDefault();
      const go = () => {
        const el = document.getElementById(link.getAttribute("data-scroll-to"));
        if (el) el.scrollIntoView({ behavior: isReduced() ? "auto" : "smooth", block: "start" });
      };
      const hash = window.location.hash;
      if (hash && hash !== "#/" && hash !== "#") {
        window.location.hash = "#/";
        const started = performance.now();
        const waitForCatalog = () => {
          const catalog = document.getElementById("catalogView");
          if (catalog && !catalog.classList.contains("hidden")) go();
          else if (performance.now() - started < 1500) requestAnimationFrame(waitForCatalog);
        };
        requestAnimationFrame(waitForCatalog);
      } else {
        go();
      }
    });

    document.addEventListener("keydown", (ev) => {
      const search = document.getElementById("searchInput");
      if (!search) return;
      const typing = ev.target.closest && ev.target.closest("input, textarea, select, [contenteditable='true']");
      if (ev.key === "/" && !typing && !ev.ctrlKey && !ev.metaKey && !ev.altKey) {
        ev.preventDefault();
        search.focus();
        search.select();
      } else if ((ev.key === "k" || ev.key === "K") && (ev.ctrlKey || ev.metaKey)) {
        ev.preventDefault();
        search.focus();
        search.select();
      } else if (ev.key === "Escape" && ev.target === search) {
        if (search.value) {
          search.value = "";
          search.dispatchEvent(new Event("input", { bubbles: true }));
        } else {
          search.blur();
        }
      }
    });
  }

  /* ---------- Thumb navigation & Liquid Glass Dock ---------- */
  function initMobileNavigation() {
    const mobileNav = document.querySelector(".mobile-nav");
    const items = Array.from(document.querySelectorAll(".mobile-nav [data-nav]"));
    let lens = mobileNav ? mobileNav.querySelector(".liquid-glass-lens") : null;
    if (mobileNav && !lens) {
      lens = document.createElement("div");
      lens.className = "liquid-glass-lens";
      lens.setAttribute("aria-hidden", "true");
      mobileNav.prepend(lens);
    }

    const lg = { pos: 0, targetPos: 0, vel: 0, lift: 0, targetLift: 0, liftVel: 0, raf: 0, lastTs: 0, dragging: false, moved: false, downX: 0, preview: -1, inited: false };

    const clampIdx = (i) => Math.max(0, Math.min(items.length - 1, i));
    const applyVisuals = () => {
      if (!mobileNav || !items.length) return;
      const cs = getComputedStyle(mobileNav);
      const padL = parseFloat(cs.paddingLeft) || 6;
      const padR = parseFloat(cs.paddingRight) || 6;
      const innerW = Math.max(1, mobileNav.clientWidth - padL - padR);
      const slotW = innerW / items.length;
      const stretch = Math.min(0.28, Math.abs(lg.vel) * 0.028);
      const w = (slotW - 4) * (1 + 0.07 * lg.lift + stretch);
      const cx = padL + (lg.pos + 0.5) * slotW;
      const x = cx - w * 0.5;
      mobileNav.style.setProperty("--lg-x", `${x.toFixed(2)}px`);
      mobileNav.style.setProperty("--lg-w", `${w.toFixed(2)}px`);
      mobileNav.style.setProperty("--lg-lift", lg.lift.toFixed(3));
      items.forEach((el, idx) => {
        const active = idx === lg.preview;
        el.classList.toggle("is-lens-focus", active && lg.lift > 0.08);
      });
    };

    const tick = (ts) => {
      lg.raf = 0;
      const dt = Math.min(0.032, Math.max(0.004, (ts - (lg.lastTs || ts)) / 1000));
      lg.lastTs = ts;
      if (!lg.dragging || !lg.moved) {
        const f = (lg.targetPos - lg.pos) * 320 - lg.vel * 24;
        lg.vel += f * dt;
        lg.pos += lg.vel * dt;
      }
      if (!lg.dragging && Math.abs(lg.targetPos - lg.pos) < 0.045 && Math.abs(lg.vel) < 0.25) lg.targetLift = 0;
      const lf = (lg.targetLift - lg.lift) * 260 - lg.liftVel * 22;
      lg.liftVel += lf * dt;
      lg.lift = Math.max(0, Math.min(1.16, lg.lift + lg.liftVel * dt));
      applyVisuals();
      const settled = !lg.dragging && Math.abs(lg.targetPos - lg.pos) < 0.003 && Math.abs(lg.vel) < 0.01 && Math.abs(lg.targetLift - lg.lift) < 0.004 && Math.abs(lg.liftVel) < 0.01;
      if (!settled) lg.raf = requestAnimationFrame(tick);
      else { lg.pos = lg.targetPos; lg.lift = lg.targetLift; lg.vel = 0; lg.liftVel = 0; applyVisuals(); }
    };

    const kick = (liftUp) => {
      if (isReduced()) { lg.pos = lg.targetPos; lg.lift = 0; lg.vel = 0; lg.liftVel = 0; applyVisuals(); return; }
      if (liftUp) lg.targetLift = 1;
      if (!lg.raf) { lg.lastTs = performance.now(); lg.raf = requestAnimationFrame(tick); }
    };

    if (mobileNav && items.length) {
      mobileNav.addEventListener("pointerdown", (ev) => {
        if (ev.button > 0 || isReduced()) return;
        lg.dragging = true;
        lg.moved = false;
        lg.downX = ev.clientX;
        const rect = mobileNav.getBoundingClientRect();
        const slotW = Math.max(1, rect.width / items.length);
        lg.preview = clampIdx(Math.floor((ev.clientX - rect.left) / slotW));
        kick(true);
      }, { passive: true });

      window.addEventListener("pointermove", (ev) => {
        if (!lg.dragging) return;
        if (Math.abs(ev.clientX - lg.downX) > 6) lg.moved = true;
        const rect = mobileNav.getBoundingClientRect();
        const slotW = Math.max(1, rect.width / items.length);
        const raw = ((ev.clientX - rect.left) / slotW) - 0.5;
        lg.targetPos = Math.max(-0.16, Math.min(items.length - 1 + 0.16, raw));
        if (lg.moved) {
          lg.pos = lg.pos + (lg.targetPos - lg.pos) * 0.42;
          lg.preview = clampIdx(Math.round(lg.pos));
          applyVisuals();
        }
        kick(true);
      }, { passive: true });

      const endDrag = (cancel) => {
        if (!lg.dragging) return;
        const wasMoved = lg.moved;
        lg.dragging = false;
        lg.moved = false;
        const chosen = clampIdx(Math.round(lg.pos));
        lg.targetPos = chosen;
        lg.preview = chosen;
        kick(true);
        if (!cancel && wasMoved && items[chosen]) {
          mobileNav.dataset.skipClickUntil = String(Date.now() + 260);
          const href = items[chosen].getAttribute("href");
          if (href) location.hash = href;
        }
      };
      window.addEventListener("pointerup", () => endDrag(false), { passive: true });
      window.addEventListener("pointercancel", () => endDrag(true), { passive: true });
      mobileNav.addEventListener("click", (ev) => {
        if (Number(mobileNav.dataset.skipClickUntil || 0) > Date.now()) { ev.preventDefault(); }
      });
      window.addEventListener("resize", () => applyVisuals(), { passive: true });
    }

    const sync = () => {
      const hash = location.hash;
      const section = /^#(?:download|ios-install)/.test(hash) ? "download"
        : /^#(?:account|u=|messages|chat=)/.test(hash) ? "account"
        : /^#(?:settings|kitties|privacy|terms)/.test(hash) ? "settings" : "catalog";
      let activeIdx = 0;
      items.forEach((item, idx) => {
        const active = item.dataset.nav === section;
        if (active) activeIdx = idx;
        item.classList.toggle("active", active);
        if (active) item.setAttribute("aria-current", "page");
        else item.removeAttribute("aria-current");
      });
      lg.targetPos = activeIdx;
      lg.preview = activeIdx;
      if (!lg.inited) { lg.inited = true; lg.pos = activeIdx; applyVisuals(); }
      else kick(true);

      document.querySelectorAll('[data-store-nav]').forEach(item=>{
        const active=item.dataset.storeNav==='messages'?/^#(?:messages|chat=)/.test(hash):(!hash||/^#(?:\/|app=|$)/.test(hash));
        if(active)item.setAttribute('aria-current','page');else item.removeAttribute('aria-current');
      });
      syncDownload();
    };
    const keyboard = () => {
      const input = document.activeElement;
      const typing = input && input.matches("input:not([type=button]):not([type=checkbox]):not([type=radio]), textarea, [contenteditable=true]");
      const shrunk = window.visualViewport && window.visualViewport.height < window.innerHeight * .78;
      html.classList.toggle("keyboard-open", Boolean(typing && shrunk));
      scheduleDownload();
    };
    window.addEventListener("hashchange", sync);
    document.addEventListener("focusin", keyboard);
    document.addEventListener("focusout", () => requestAnimationFrame(keyboard));
    if (window.visualViewport) window.visualViewport.addEventListener("resize", keyboard, { passive: true });
    sync();
    requestAnimationFrame(applyVisuals);
  }

  /* ---------- Pointer-only depth: at most one measurement per frame ---------- */
  function initPointerMotion() {
    let frame = 0;
    let active = null;
    let point = null;
    const art = document.querySelector(".hero-art");
    const reset = () => {
      if (frame) cancelAnimationFrame(frame);
      frame = 0;
      if (active) {
        active.classList.remove("is-tilting");
        ["--tilt-x", "--tilt-y"].forEach((key) => active.style.removeProperty(key));
      }
      if (art) ["--px", "--py"].forEach((key) => art.style.removeProperty(key));
      active = null;
    };
    const move = (ev) => {
      if (ev.pointerType !== "mouse" || !finePointer || !finePointer.matches || innerWidth <= 720 || isReduced()) return;
      const target = ev.target.closest(".app-card, .hero");
      if (!target) { reset(); return; }
      if (active !== target) { reset(); active = target; }
      point = { x: ev.clientX, y: ev.clientY };
      if (frame) return;
      frame = requestAnimationFrame(() => {
        frame = 0;
        if (!active || !active.isConnected || isReduced()) { reset(); return; }
        const r = active.getBoundingClientRect();
        const x = Math.max(-1, Math.min(1, (point.x - r.left) / r.width * 2 - 1));
        const y = Math.max(-1, Math.min(1, (point.y - r.top) / r.height * 2 - 1));
        if (active.classList.contains("hero")) {
          if (art) { art.style.setProperty("--px", x.toFixed(3)); art.style.setProperty("--py", y.toFixed(3)); }
        } else {
          active.classList.add("is-tilting");
          active.style.setProperty("--tilt-x", `${(-y * 3).toFixed(2)}deg`);
          active.style.setProperty("--tilt-y", `${(x * 4).toFixed(2)}deg`);
        }
      });
    };
    document.querySelectorAll(".hero, #appsGrid").forEach((container) => {
      container.addEventListener("pointermove", move, { passive: true });
      container.addEventListener("pointerleave", reset, { passive: true });
    });
    window.addEventListener("scroll", reset, { passive: true });
    window.addEventListener("resize", reset, { passive: true });
    window.addEventListener("hashchange", reset);
    window.addEventListener("blur", reset);
    const syncMotion = () => {
      html.classList.toggle("motion-paused", document.hidden);
      if (document.hidden || isReduced()) reset();
    };
    document.addEventListener("visibilitychange", syncMotion);
    if (reducedQuery) reducedQuery.addEventListener("change", syncMotion);
    // The in-app motion switch changes the root class without reloading.
    new MutationObserver(syncMotion).observe(html, { attributes: true, attributeFilter: ["class"] });
    syncMotion();
  }

    /* ---------- Screenshot gallery (lightbox navigation) ---------- */
  function initGallery() {
    const dialog = document.getElementById("lightboxDialog");
    const img = document.getElementById("lightboxImg");
    const caption = document.getElementById("lightboxCaption");
    const counter = document.getElementById("lightboxCounter");
    const prev = document.getElementById("lightboxPrev");
    const next = document.getElementById("lightboxNext");
    if (!dialog || !img) return;
    img.draggable = false;
    img.style.touchAction = "pan-y";

    const items = () => Array.from(document.querySelectorAll("#detailView [data-zoom-src]")).map((b) => ({
      src: b.getAttribute("data-zoom-src"),
      title: b.getAttribute("data-zoom-title") || ""
    }));
    const currentIndex = (list) => list.findIndex((it) => it.src === img.getAttribute("src"));

    const refresh = () => {
      const list = items();
      const i = currentIndex(list);
      const multi = list.length > 1 && i >= 0;
      if (prev) prev.hidden = !multi;
      if (next) next.hidden = !multi;
      if (counter) counter.textContent = multi ? `${i + 1} / ${list.length}` : "";
    };
    img.addEventListener("load", refresh);
    img.addEventListener("error", () => {
      if (caption) caption.textContent = "Не удалось загрузить скриншот. Попробуйте открыть его ещё раз.";
    });

    const go = (dir) => {
      const list = items();
      if (list.length < 2) return;
      const i = currentIndex(list);
      const it = list[(i + dir + list.length) % list.length];
      img.style.setProperty("--swap-dir", `${dir * 28}px`);
      img.classList.remove("is-swapping");
      void img.offsetWidth;
      img.src = it.src;
      img.alt = it.title;
      if (caption) caption.textContent = it.title;
      img.classList.add("is-swapping");
      refresh();
    };

    if (prev) prev.addEventListener("click", () => go(-1));
    if (next) next.addEventListener("click", () => go(1));
    dialog.addEventListener("keydown", (ev) => {
      if (ev.key === "ArrowLeft") {
        ev.preventDefault();
        go(-1);
      } else if (ev.key === "ArrowRight") {
        ev.preventDefault();
        go(1);
      }
    });

    let startX = null;
    img.addEventListener("pointerdown", (ev) => {
      startX = ev.clientX;
      if (img.setPointerCapture) img.setPointerCapture(ev.pointerId);
    });
    img.addEventListener("pointercancel", () => { startX = null; });
    img.addEventListener("pointerup", (ev) => {
      if (startX === null) return;
      const dx = ev.clientX - startX;
      startX = null;
      if (Math.abs(dx) > 40) go(dx < 0 ? 1 : -1);
    });

    new MutationObserver(() => {
      if (dialog.open) refresh();
    }).observe(dialog, { attributes: true, subtree: true, attributeFilter: ["open", "src"] });
  }

  /* ---------- Boot ---------- */
  document.querySelectorAll(".reveal").forEach((el) => {
    if (el.getBoundingClientRect().top < window.innerHeight) el.classList.add("is-visible");
  });
  html.classList.add("js-ready");
  hydrateIcons(document);
  initRipple();
  initScrollChrome();
  initNavigationHelpers();
  initMobileNavigation();
  initPointerMotion();
  initGallery();
  observeReveals(document);
  observeMotion(document);

  const mo = new MutationObserver((mutations) => {
    let indicatorsChanged = false;
    for (const m of mutations) {
      if (m.type === "attributes") {
        if (m.target.matches(".view-section, [data-indicator-group], [role=tab]")) indicatorsChanged = true;
        continue;
      }
      for (const node of m.addedNodes) {
        if (!(node instanceof Element) || node.matches(".ripple, .paw-particle, svg, path")) continue;
        hydrateIcons(node);
        observeReveals(node);
        observeMotion(node);
        if (node.matches("[data-indicator-group]") || node.querySelector("[data-indicator-group]")) indicatorsChanged = true;
      }
      // Filters and route changes replace cards. Release detached targets so
      // observers do not keep old pages alive during a long browsing session.
      for (const node of m.removedNodes) {
        if (node instanceof Element && !node.isConnected && !node.matches(".ripple, .paw-particle, svg, path")) releaseObservers(node);
      }
    }
    if (indicatorsChanged) scheduleIndicators();
  });
  mo.observe(document.body, { childList: true, subtree: true, attributes: true, attributeFilter: ["class"] });
  if (document.fonts && document.fonts.ready) document.fonts.ready.then(scheduleIndicators);
  scheduleIndicators();

  window.HSUI = { iconSvg, transition, themeTransition, isReduced, syncIndicators: scheduleIndicators, syncDownload };
})();
