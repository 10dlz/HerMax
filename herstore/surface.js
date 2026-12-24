/* HerStore surface theme controller: Liquid Glass vs Material You (MD3) */
(function () {
  "use strict";

  var KEY = "herstore_surface";
  var html = document.documentElement;

  function readSurface() {
    try {
      var q = new URLSearchParams(window.location.search).get("surface");
      if (q === "glass" || q === "md3") return q;
    } catch (_) {}
    try {
      var v = localStorage.getItem(KEY);
      if (v === "glass" || v === "md3") return v;
    } catch (_) {}
    return "glass";
  }

  function writeSurface(val) {
    try {
      localStorage.setItem(KEY, val);
    } catch (_) {}
  }

  function supportsEdgeRefraction() {
    var ua = navigator.userAgent || "";
    if (/Firefox\/|FxiOS\//i.test(ua)) return false;
    if (/iPhone|iPad|iPod/i.test(ua)) return false;
    var isSafariOnly = /Safari/i.test(ua) && !/Chrome|Chromium|Edg|OPR|YaBrowser/i.test(ua);
    if (isSafariOnly) return false;
    return Boolean(window.chrome || /Chrome\/|Edg\/|OPR\/|YaBrowser/i.test(ua));
  }

  function buildEdgeBezelMap(w, h, radius, bezel) {
    var c = document.createElement("canvas");
    c.width = w;
    c.height = h;
    var ctx = c.getContext("2d");
    if (!ctx) return "";
    var img = ctx.createImageData(w, h);
    var d = img.data;
    var hw = w * 0.5;
    var hh = h * 0.5;

    function sdRounded(x, y) {
      var qx = Math.abs(x) - (hw - radius);
      var qy = Math.abs(y) - (hh - radius);
      var mx = qx > 0 ? qx : 0;
      var my = qy > 0 ? qy : 0;
      var inD = qx > qy ? qx : qy;
      return (inD < 0 ? inD : 0) + Math.hypot(mx, my) - radius;
    }

    for (var y = 0; y < h; y++) {
      var py = y + 0.5 - hh;
      for (var x = 0; x < w; x++) {
        var px = x + 0.5 - hw;
        var dist = -sdRounded(px, py);
        var idx = (y * w + x) * 4;
        var rVal = 128;
        var gVal = 128;
        if (dist >= 0 && dist < bezel) {
          var gx = -(sdRounded(px + 1, py) - sdRounded(px - 1, py));
          var gy = -(sdRounded(px, py + 1) - sdRounded(px, py - 1));
          var len = Math.hypot(gx, gy) || 1;
          var nx = gx / len;
          var ny = gy / len;
          var t = 1 - dist / bezel;
          var curve = Math.pow(t, 1.3);
          rVal = Math.max(0, Math.min(255, Math.round(128 + nx * curve * 127)));
          gVal = Math.max(0, Math.min(255, Math.round(128 + ny * curve * 127)));
        }
        d[idx] = rVal;
        d[idx + 1] = gVal;
        d[idx + 2] = 128;
        d[idx + 3] = 255;
      }
    }
    ctx.putImageData(img, 0, 0);
    return c.toDataURL("image/png");
  }

  function injectRefractionFilter() {
    if (!supportsEdgeRefraction()) {
      html.removeAttribute("data-refract");
      return;
    }
    html.setAttribute("data-refract", "1");
    if (document.getElementById("hsLgFilterRoot")) return;

    // Exact 20px optical edge refraction maps (scale 48-52) keeping the center flat & legible
    var cardMap = buildEdgeBezelMap(380, 440, 28, 22);
    var wideMap = buildEdgeBezelMap(960, 340, 34, 22);
    var btnMap = buildEdgeBezelMap(210, 48, 16, 13);
    if (!cardMap || !wideMap || !btnMap) return;

    var holder = document.createElement("div");
    holder.id = "hsLgFilterRoot";
    holder.setAttribute("aria-hidden", "true");
    holder.style.cssText = "position:fixed;width:0;height:0;overflow:hidden;pointer-events:none;z-index:-1;";
    holder.innerHTML =
      '<svg width="0" height="0" focusable="false" aria-hidden="true">' +
      '<defs>' +
      '<filter id="hs-lg-refract" x="0%" y="0%" width="100%" height="100%" color-interpolation-filters="sRGB">' +
      '<feImage href="' + cardMap + '" x="0" y="0" width="100%" height="100%" preserveAspectRatio="none" result="edgeCard"/>' +
      '<feDisplacementMap in="SourceGraphic" in2="edgeCard" scale="52" xChannelSelector="R" yChannelSelector="G"/>' +
      '</filter>' +
      '<filter id="hs-lg-refract-wide" x="0%" y="0%" width="100%" height="100%" color-interpolation-filters="sRGB">' +
      '<feImage href="' + wideMap + '" x="0" y="0" width="100%" height="100%" preserveAspectRatio="none" result="edgeWide"/>' +
      '<feDisplacementMap in="SourceGraphic" in2="edgeWide" scale="54" xChannelSelector="R" yChannelSelector="G"/>' +
      '</filter>' +
      '<filter id="hs-lg-refract-btn" x="0%" y="0%" width="100%" height="100%" color-interpolation-filters="sRGB">' +
      '<feImage href="' + btnMap + '" x="0" y="0" width="100%" height="100%" preserveAspectRatio="none" result="edgeBtn"/>' +
      '<feDisplacementMap in="SourceGraphic" in2="edgeBtn" scale="44" xChannelSelector="R" yChannelSelector="G"/>' +
      '</filter>' +
      '</defs>' +
      '</svg>';
    document.body.appendChild(holder);
  }

  function syncSwitchButtons(surface) {
    var btns = document.querySelectorAll("[data-surface-opt]");
    for (var i = 0; i < btns.length; i++) {
      var opt = btns[i].getAttribute("data-surface-opt");
      var on = opt === surface;
      btns[i].setAttribute("aria-pressed", on ? "true" : "false");
      btns[i].classList.toggle("is-active", on);
    }
  }

  function applySurface(surface, x, y) {
    var next = surface === "md3" ? "md3" : "glass";
    var update = function () {
      html.setAttribute("data-surface", next);
      writeSurface(next);
      syncSwitchButtons(next);
      window.dispatchEvent(new CustomEvent("herstore:surfacechange", { detail: { surface: next } }));
    };
    if (window.HSUI && typeof window.HSUI.themeTransition === "function" && typeof x === "number") {
      window.HSUI.themeTransition(update, x, y);
    } else {
      update();
    }
  }

  function ensureHeaderSwitch() {
    var barActions = document.querySelector(".top-bar .bar-actions");
    if (!barActions) return;
    if (!document.getElementById("surfaceSwitch")) {
      var sw = document.createElement("div");
      sw.id = "surfaceSwitch";
      sw.className = "surface-switch";
      sw.setAttribute("role", "group");
      sw.setAttribute("aria-label", "Стиль оформления: Liquid Glass или Material You");
      sw.innerHTML =
        '<button type="button" class="surface-opt" data-surface-opt="glass" aria-pressed="false" title="Liquid Glass">' +
        '<span class="ss-full">Liquid Glass</span><span class="ss-short">Glass</span>' +
        '</button>' +
        '<button type="button" class="surface-opt" data-surface-opt="md3" aria-pressed="false" title="Material You">' +
        '<span class="ss-full">Material You</span><span class="ss-short">MD3</span>' +
        '</button>';
      var modeBtn = document.getElementById("modeBtn");
      barActions.insertBefore(sw, modeBtn || barActions.firstChild);
    }
    var swEl = document.getElementById("surfaceSwitch");
    if (swEl && !swEl.dataset.bound) {
      swEl.dataset.bound = "1";
      swEl.addEventListener("click", function (e) {
        var btn = e.target && e.target.closest ? e.target.closest("[data-surface-opt]") : null;
        if (!btn) return;
        var target = btn.getAttribute("data-surface-opt");
        if (target === html.getAttribute("data-surface")) return;
        var r = btn.getBoundingClientRect();
        applySurface(target, r.left + r.width / 2, r.top + r.height / 2);
      });
    }
    syncSwitchButtons(readSurface());
  }

  function init() {
    var initial = readSurface();
    html.setAttribute("data-surface", initial);
    injectRefractionFilter();
    ensureHeaderSwitch();
    syncSwitchButtons(initial);
  }

  html.setAttribute("data-surface", readSurface());
  if (supportsEdgeRefraction()) html.setAttribute("data-refract", "1");

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", init);
  } else {
    init();
  }

  window.addEventListener("storage", function (e) {
    if (e && e.key === KEY && (e.newValue === "glass" || e.newValue === "md3")) {
      html.setAttribute("data-surface", e.newValue);
      syncSwitchButtons(e.newValue);
    }
  });
})();
