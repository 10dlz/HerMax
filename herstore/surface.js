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
    html.removeAttribute("data-refract");
    ensureHeaderSwitch();
    syncSwitchButtons(initial);
  }

  html.setAttribute("data-surface", readSurface());
  html.removeAttribute("data-refract");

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
