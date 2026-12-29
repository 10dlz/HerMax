"""Generate static SEO landing pages, sitemap.xml, and SSR homepage blocks from herstore/catalog.json."""
import datetime
import html
import json
import pathlib
import re

ROOT = pathlib.Path(__file__).resolve().parent
HERSTORE = ROOT / "herstore"
CATALOG_PATH = HERSTORE / "catalog.json"
INDEX_PATH = HERSTORE / "index.html"
SITEMAP_PATH = HERSTORE / "sitemap.xml"
BASE_URL = "https://herstore.fun"
TODAY = datetime.date.today().isoformat()
ASSET_VER = "56"

SEO_META = {
    "hermax": {
        "title": "Скачать HerMax 2.8.0 APK — мод MAX 26.46.1 без VPN и Firebase | HerStore",
        "h1": "HerMax 2.8.0 — скачать APK",
        "meta_desc": "Скачать HerMax 2.8.0 APK (база MAX 26.46.1): полный уход от Firebase на собственный сервер в Москве, работа в РФ без VPN, обои чатов, гирлянда, Котики Her 2.0, M3 Expressive и Анти-удаление Pro.",
        "keywords": "HerMax, скачать HerMax, HerMax 2.8.0, HerMax 2.8, HerMax APK, мод MAX, MAX 26.46.1 мод, HerMax Studio, ru.oneme.app, ХерМакс, ХерСтор, dlzher",
        "category_schema": "CommunicationApplication",
        "lead": "Мод клиента MAX (свежая база 26.46.1, собственный сервер в Москве без Firebase): обои чатов, интерактивная гирлянда, снег и угольки, Котики Her 2.0, 7 форм аватарок и лоадер M3 Expressive, 8 иконок, островок музыки и Анти-удаление Pro.",
        "faq": [
            ("Относится ли HerMax к официальному MAX или Госуслугам?", "Нет. HerMax и HerStore — независимые неофициальные проекты. Мы не связаны с ООО «Коммуникационная Платформа» (официальным MAX), Госуслугами (ЕСИА) или VK. Использование модификации — на ваш страх и риск."),
            ("Почему при входе просит Госуслуги и как этого избежать?", "Проверку включает сам сервер MAX (чаще всего при отсутствии «Пароля для входа», частых сбросах сессий, смене IP/VPN или удалении приложения). ДО удаления официального MAX обязательно включите Настройки → Безопасность → Пароль для входа и по возможности войдите в web.max.ru. После перехода обновляйте HerMax только поверх, не удаляя его."),
            ("У меня нет Госуслуг, а MAX не пускает — можете снять проверку?", "Нет, мы не можем отключить серверную проверку Госуслуг или восстановить доступ к аккаунту, так как не имеем отношения к серверам MAX. Из легальных вариантов: попробуйте вход через web.max.ru или другое уже авторизованное устройство (QR), повторите попытку позже без VPN с обычной мобильной сети либо обратитесь в официальную поддержку MAX."),
            ("Как установить HerMax и не потерять доступ к аккаунту?", "ДО удаления официального MAX поставьте «Пароль для входа» (Настройки → Безопасность) и войдите в web.max.ru. После этого удалите оригинал и ставьте HerMax.apk. Поверх HerMax 2.7.x / 2.8.0 обновление ставится без удаления и без повторного входа."),
            ("Где открыть настройки HerMax Studio?", "Откройте вкладку настроек внутри MAX и нажмите на верхнюю карточку HerMax Studio."),
            ("Как активировать код значка?", "Нажмите «Ввести код» в HerMax Studio или активируйте напрямую на herstore.fun по MAX ID (работает в РФ без VPN).")
        ],
    },
    "hermax-pc": {
        "title": "Скачать HerMax PC 2.8.0 для Windows — нативный клиент MAX без Firebase | HerStore",
        "h1": "HerMax PC 2.8.0 — скачать для Windows",
        "meta_desc": "Скачать HerMax PC v2.8.0 (Setup.exe, Windows 10/11 x64): нативный C++/Qt клиент MAX на собственном сервере в Москве без Firebase и VPN, с обоями чатов, гирляндой, снегом, Котиками Her 2.0, Призраком и Сейфом по PIN.",
        "keywords": "HerMax PC, скачать HerMax на ПК, HerMax Windows, HerMax Setup.exe, мод MAX на компьютер, HerMax 2.8.0 PC, dlz10",
        "category_schema": "CommunicationApplication",
        "lead": "Нативный клиент HerMax v2.8.0 для Windows 10/11 (x64) на базе официального ПК-клиента MAX: полный перенос на собственный сервер в Москве без Firebase и без VPN.",
        "faq": [
            ("Относится ли HerMax PC к официальному MAX или Госуслугам?", "Нет. HerMax PC и HerStore — независимые неофициальные проекты, не связанные с ООО «Коммуникационная Платформа» (официальным MAX), Госуслугами или VK. Мы не можем отключать серверные проверки или восстанавливать доступ к аккаунтам."),
            ("Что делать, если при входе просит Госуслуги?", "Проверку включает сервер MAX (часто после частых сбросов сессий, смены IP/VPN или отсутствия «Пароля для входа»). Включите пароль в настройках безопасности MAX, попробуйте вход через web.max.ru или другое уже авторизованное устройство без VPN, либо обратитесь в официальную поддержку MAX."),
            ("Есть ли в HerMax PC исходный код?", "Нет, исходный код десктопной сборки на C++/QML закрыт. Для аудита открыты только .smali-модули Android-версии."),
            ("Как установить HerMax PC на Windows 10/11?", "Скачайте HerMax-PC-v2.8.0-Setup.exe (208.6 МБ), при появлении SmartScreen выберите «Подробнее» → «Выполнить в любом случае»."),
            ("Где находятся настройки HerMax PC?", "Откройте Настройки внутри клиента и выберите вкладку «HerMax PC».")
        ],
    },
    "hergram": {
        "title": "Скачать HerGram 2.4.2 APK (32/64-bit и Universal) — мод Telegram с плагинами | HerStore",
        "h1": "HerGram 2.4.2 — скачать APK",
        "meta_desc": "Скачать HerGram 2.4.2 APK (xyz.dlz10.hergram) для 32-bit, 64-bit и Universal: новая иконка как в HerStore, система плагинов и макросов, блокировка рекламы в каналах, полный режим Призрака, iOS 26 Liquid Glass и Material You 3.",
        "keywords": "HerGram, скачать HerGram, HerGram 2.4.2 APK, HerGram 32 bit, HerGram arm64, плагины Telegram Android, xyz.dlz10.hergram, Невидимка, AyuGram, Material You, ХерГрам, dlz10",
        "category_schema": "CommunicationApplication",
        "lead": "Мод Telegram Android в отдельном пакете xyz.dlz10.hergram для любых устройств (Universal, 64-bit arm64 и 32-bit armeabi-v7a): новая иконка HerStore, система плагинов и макросов, блокировка рекламы, полный режим Призрака, Liquid Glass и 28 значков.",
        "faq": [
            ("Какой APK выбрать: Universal, 64-bit или 32-bit?", "Для большинства современных Android берите 64-bit (arm64-v8a · 37.9 МБ), для старых или бюджетных телефонов — 32-bit (armeabi-v7a · 36.7 МБ), а Universal (67.8 МБ) подойдёт гарантированно на любое устройство и эмулятор."),
            ("Нужно ли удалять официальный Telegram?", "Нет. У HerGram отдельный идентификатор пакета xyz.dlz10.hergram — оба клиента работают одновременно."),
            ("Как работают плагины в HerGram?", "Откройте Настройки → HerGram Studio → Плагины и макросы (или меню чата → «Плагины в чате»). Доступны калькулятор /calc, шифры /b64 /rot13 /hex, макросы ;;shrug, эффекты текста, 8 шрифтов и конструктор своих правил с обменом кодами HERPLUGIN:.")
        ],
    },
    "hertok": {
        "title": "Скачать HerTok 3.2.1 APK — мод TikTok 48.0.3 с Bento, Анти-отменой и Liquid Glass | HerStore",
        "h1": "HerTok 3.2.1 — скачать APK",
        "meta_desc": "Скачать HerTok 3.2.1 APK на базе TikTok 48.0.3: Bento Studio 2×2 (RU/EN), Анти-отмена отправки ЛС со значком мусорки, фоновый Режим подкаста, очередь «Посмотреть позже», лента из ЛС, сортировка видео профиля, HerBlock и iOS 26 Liquid Glass.",
        "keywords": "HerTok, скачать HerTok, HerTok 3.2.1, HerTok APK, мод TikTok, плагины TikTok, TikTok 48.0.3 мод, TikTok Liquid Glass, TikTok антиудаление, TikTok без водяного знака, TikTok Material You, com.zhiliaoapp.musically, dlz10",
        "category_schema": "MultimediaApplication",
        "lead": "Флагманский мод TikTok 48.0.3 для Android arm64: Bento Studio 2×2 (Auto RU/EN), Анти-отмена отправки ЛС со значком мусорки и живым превью, фоновый «Режим подкаста» с выкл. экраном, приватная очередь «Посмотреть позже», лента из ЛС, сортировка профиля, HerBlock и отключаемый iOS 26 Liquid Glass.",
        "faq": [
            ("Как установить HerTok?", "Поверх старого HerTok (v2.4.x / v3.0.0 / v3.1.x / v3.2.x) обновляется без удаления и с сохранением аккаунта. Если стоит официальный TikTok — удалите его перед установкой HerTok.apk (arm64)."),
            ("Как работает Анти-отмена отправки в ЛС?", "Включите «Анти-отмена сообщений» в Bento или Приватности: если собеседник (или вы сами в течение часа) нажмёт «Отменить отправку», сообщение и медиа останутся в чате со значком мусорки и попадут в локальный архив."),
            ("Как настроить стиль интерфейса и плагины?", "Откройте HerTok Studio (вкладка в настройках TikTok или кнопка быстрого доступа): можно выбрать стандартный TikTok с фиолетовым акцентом, Material You 3 или iOS 26 Liquid Glass, а также включить встроенные модули и .htjs-скрипты.")
        ],
    },
    "hertube": {
        "title": "Скачать HerTube 2.2.0 APK — YouTube со Встроенным VPN и Liquid Glass 120 Гц | HerStore",
        "h1": "HerTube 2.2.0 — скачать APK",
        "meta_desc": "Скачать HerTube 2.2.0 APK (xyz.dlz10.hertube): нативный YouTube со встроенным шифр-туннелем VPN и автопереключением ByeDPI/Edge VPN/Tor obfs4, 120 Гц AGSL Liquid Glass, Ambilight, входом в Google, таймером сна, котиками HerTok и Плеером+.",
        "keywords": "HerTube, скачать HerTube, HerTube 2.2.0 APK, YouTube встроенный VPN, YouTube без VPN Android, ByeDPI YouTube, xyz.dlz10.hertube, dlz10",
        "category_schema": "MultimediaApplication",
        "lead": "100% нативный клиент YouTube (xyz.dlz10.hertube) для Android 7.0+ на Jetpack Compose и Media3: встроенный шифрованный VPN HerTube с автопереключением (ByeDPI -> Edge VPN -> Tor + obfs4), 120 Гц AGSL Liquid Glass док, Ambilight, вход в Google, таймер сна, котики HerTok и Плеер+.",
        "faq": [
            ("Как работает YouTube в HerTube без стороннего VPN?", "В HerTube v2.2.0 встроен собственный шифрованный VPN-туннель (Edge MUX + SNI-split) с автопереключением поверх ByeDPI (libciadpi.so) и Tor с мостами obfs4 (libobfs4proxy.so). Если провайдер блокирует прямой трафик, приложение само переходит в туннель или включается кнопкой «Включить встроенный VPN» в 1 тап."),
            ("Нужно ли удалять официальный YouTube?", "Нет. HerTube использует отдельный пакет xyz.dlz10.hertube и устанавливается параллельно с обычным YouTube."),
            ("Как убрать чужие рекомендации и включить котиков?", "Лента по умолчанию настроена на RU, а страну можно переключить в HerTube Studio → Темы и Стиль или войти в свой Google-аккаунт кнопкой «Войти» в шапке. Котики по умолчанию выключены и включаются в HerTube Studio → Котики.")
        ],
    },
    "herlauncher": {
        "title": "Скачать HerLauncher 1.7.1 APK — Pixel лаунчер Liquid Glass + HerAi | HerStore",
        "h1": "HerLauncher 1.7.1 — скачать APK",
        "meta_desc": "Скачать HerLauncher 1.7.1 APK (2.20 МБ) для Android 8.0+: исправлен Drag-and-Drop по страницам и ячейкам с сохранением раскладки, Apple Liquid Glass (AGSL), крупные папки 2×2, стеклянные виджеты, 3D-переходы и HerAi с голосом Gemini.",
        "keywords": "HerLauncher, скачать HerLauncher, HerLauncher 1.7.1, Pixel лаунчер APK, Liquid Glass лаунчер Android, Material You лаунчер, HerAi, com.herlauncher.app, dlz10",
        "category_schema": "UtilitiesApplication",
        "lead": "Лёгкий Pixel-лаунчер Apple Liquid Glass + Material 3 Expressive (2.20 МБ): стабильный Drag-and-Drop по страницам и ячейкам, перетаскиваемый док с преломлением, крупные папки 2×2, стеклянные виджеты, 3D-перелистывание 120 Гц и HerAi (котик HerMax) с реальным голосом Gemini.",
        "faq": [
            ("Как сделать HerLauncher основным рабочим столом?", "Откройте настройки лаунчера и нажмите на верхний баннер «Завершите настройку», чтобы выбрать HerLauncher по умолчанию."),
            ("Как сделать большую папку 2×2 или включить 3D Куб?", "Удерживайте папку на рабочем столе и выберите «Большая папка 2×2». Эффекты перелистывания страниц (3D Куб, Карусель, Карточки, Глубина) настраиваются в Настройки → Анимации."),
            ("Как работает голосовой ассистент HerAi?", "Нажмите на котика HerMax или микрофон в доке. Встроенный пробный режим (150 запросов) и озвучка голосами Gemini TTS работают сразу без ключа; при желании можно вставить свой API-ключ в Настройки → HerAi.")
        ],
    },
}

ICONS_FILE = {
    "hermax": "../assets/icons/icon_hermax.svg",
    "hermax-pc": "../assets/icons/icon_hermax_pc.svg",
    "hergram": "../assets/icons/icon_hergram.svg",
    "hertok": "../assets/icons/icon_hertok.svg",
    "hertube": "../assets/icons/icon_hertube.svg",
    "herlauncher": "../assets/icons/icon_herlauncher.svg",
}


def esc(v: str) -> str:
    return html.escape(str(v or ""), quote=True)


def render_app_page(app: dict, all_apps: list[dict]) -> str:
    aid = app["id"]
    seo = SEO_META[aid]
    canonical = f"{BASE_URL}/{aid}/"
    app_url_js = f"../#app={aid}"

    stats = [
        ("Версия", f"v{app['version']}"),
        ("База", app["base"]),
        ("Пакет", app["packageName"]),
        ("Размер", app["sizeMb"]),
        ("Система", app["minAndroid"]),
        ("Обновлено", app.get("publishedAt", TODAY)),
    ]
    stats_html = "\n".join(
        f'<div class="surface-card stat-card"><span class="stat-label">{esc(lbl)}</span><strong class="stat-val">{esc(val)}</strong></div>'
        for lbl, val in stats
    )

    features_html = "\n".join(
        f'<article class="surface-card info-card"><h3>{esc(f["title"])}</h3><p class="info-text">{esc(f["text"])}</p></article>'
        for f in app.get("features", [])
    )

    screens = app.get("screens") or []
    screens_html = ""
    if screens:
        thumbs = "\n".join(
            f'<figure class="screen-thumb" style="margin:0;"><img src="../{esc(s["src"])}" alt="{esc(app["name"] + " — " + s["title"])}" loading="lazy" /><figcaption style="padding:10px 12px;font-size:12px;color:var(--md-ink-muted);">{esc(s["title"])}</figcaption></figure>'
            for s in screens
        )
        screens_html = f"""
      <section class="seo-section">
        <h2>Скриншоты {esc(app['name'])}</h2>
        <div class="screens-row">{thumbs}</div>
      </section>"""

    changelog_items = []
    raw_cl = app.get("changelog") or []
    if raw_cl and isinstance(raw_cl[0], str):
        lis = "".join(f"<li>{esc(it)}</li>" for it in raw_cl)
        changelog_items.append(
            f'<article class="surface-card"><h3>v{esc(app["version"])} <span class="badge-pill">{esc(app.get("publishedAt", ""))}</span></h3><ul class="plain-list">{lis}</ul></article>'
        )
    else:
        for rel in raw_cl[:3]:
            if not isinstance(rel, dict):
                continue
            lis = "".join(f"<li>{esc(it)}</li>" for it in rel.get("items", []))
            changelog_items.append(
                f'<article class="surface-card"><h3>{esc(rel["tag"])} <span class="badge-pill">{esc(rel.get("date", ""))}</span></h3><ul class="plain-list">{lis}</ul></article>'
            )
    changelog_html = "\n".join(changelog_items)

    install_lis = "\n".join(f"<li>{esc(st)}</li>" for st in app.get("installSteps", []))
    faq_cards = "\n".join(
        f'<article class="surface-card"><h3>{esc(q)}</h3><p class="info-text" style="margin:0;">{esc(a)}</p></article>'
        for q, a in seo["faq"]
    )

    other_links = "\n".join(
        f'<a class="m3-btn m3-btn-tonal" href="../{esc(o["id"])}/">{esc(o["name"])} v{esc(o["version"])}</a>'
        for o in all_apps if o["id"] != aid
    )

    badge_btn = (
        f'<a class="m3-btn m3-btn-tonal" href="../#{aid}-badges">Активировать код значка</a>'
        if aid in ("hermax", "hergram", "hertok")
        else ""
    )
    mirror_label = "Зеркало GitHub" if "github.com" in (app.get("mirrorUrl") or "") else "Зеркало Firebase"
    mirror_btn = (
        f'<a class="m3-btn m3-btn-tonal" href="{esc(app["mirrorUrl"])}" target="_blank" rel="noopener noreferrer">{mirror_label}</a>'
        if app.get("mirrorUrl")
        else ""
    )

    schema_app = {
        "@context": "https://schema.org",
        "@type": "SoftwareApplication",
        "name": app["name"],
        "operatingSystem": app["minAndroid"],
        "applicationCategory": seo["category_schema"],
        "softwareVersion": app["version"],
        "fileSize": app["sizeMb"],
        "datePublished": app.get("publishedAt", TODAY),
        "description": app["shortDesc"],
        "url": canonical,
        "downloadUrl": app["apkUrl"],
        "author": {"@type": "Person", "name": "dlz10", "url": "https://github.com/10dlz"},
        "offers": {"@type": "Offer", "price": "0", "priceCurrency": "RUB"},
    }
    schema_bc = {
        "@context": "https://schema.org",
        "@type": "BreadcrumbList",
        "itemListElement": [
            {"@type": "ListItem", "position": 1, "name": "HerStore", "item": f"{BASE_URL}/"},
            {"@type": "ListItem", "position": 2, "name": app["name"], "item": canonical},
        ],
    }
    schema_faq = {
        "@context": "https://schema.org",
        "@type": "FAQPage",
        "mainEntity": [
            {"@type": "Question", "name": q, "acceptedAnswer": {"@type": "Answer", "text": a}}
            for q, a in seo["faq"]
        ],
    }

    variants_html = "\n".join(
        f'<a class="m3-btn m3-btn-tonal" href="{esc(v["apkUrl"])}" download>{esc(v["label"])}</a>'
        for v in (app.get("variants") or [])
    )
    primary_dl_label = (
        f'Скачать Setup.exe ({esc(app["sizeMb"])})'
        if (aid == "hermax-pc" or str(app.get("apkUrl", "")).endswith(".exe"))
        else (
            f'Скачать APK — для всех ({esc(app["sizeMb"])})'
            if (app.get("variants") or [])
            else f'Скачать APK ({esc(app["sizeMb"])})'
        )
    )
    repo_label = "Релиз GitHub" if aid == "hermax-pc" else ("Аудит (.smali)" if aid == "hermax" else "GitHub")
    og_img = (
        f"{BASE_URL}/assets/og_{aid}.png"
        if (HERSTORE / "assets" / f"og_{aid}.png").exists()
        else f"{BASE_URL}/assets/og_herstore.png"
    )

    return f"""<!DOCTYPE html>
<html lang="ru" data-seed="mono" data-mode="light" data-surface="md3">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover" />
  <title>{esc(seo['title'])}</title>
  <meta name="description" content="{esc(seo['meta_desc'])}" />
  <meta name="keywords" content="{esc(seo['keywords'])}" />
  <meta name="robots" content="index, follow" />
  <link rel="canonical" href="{esc(canonical)}" />
  <meta property="og:site_name" content="HerStore" />
  <meta property="og:locale" content="ru_RU" />
  <meta property="og:type" content="website" />
  <meta property="og:url" content="{esc(canonical)}" />
  <meta property="og:title" content="{esc(seo['title'])}" />
  <meta property="og:description" content="{esc(seo['meta_desc'])}" />
  <meta property="og:image" content="{esc(og_img)}" />
  <meta name="twitter:card" content="summary_large_image" />
  <meta name="twitter:title" content="{esc(seo['title'])}" />
  <meta name="twitter:description" content="{esc(seo['meta_desc'])}" />
  <meta name="twitter:image" content="{esc(og_img)}" />
  <meta name="theme-color" content="#F7F2FA" />
  <meta name="color-scheme" content="light dark" />
  <link rel="icon" type="image/svg+xml" href="{esc(ICONS_FILE[aid])}" />
  <script>
    (function () {{
      try {{
        var q = new URLSearchParams(window.location.search).get("code");
        if (q) {{
          window.location.replace("../#{aid}-code=" + encodeURIComponent(q));
          return;
        }}
        var d = document.documentElement;
        var h = (window.location.hostname || "").toLowerCase();
        if ((h === "herstore-app.web.app" || h === "www.herstore.fun") && window.location.search.indexOf("noredirect") === -1) {{
          window.location.replace("https://herstore.fun" + window.location.pathname + window.location.search + window.location.hash);
          return;
        }}
        var seed = localStorage.getItem("herstore_seed");
        var mode = localStorage.getItem("herstore_mode");
        var surf = localStorage.getItem("herstore_surface");
        if (!seed) seed = "mono";
        if (surf !== "glass" && surf !== "md3") surf = "md3";
        if (!mode && window.matchMedia && window.matchMedia("(prefers-color-scheme: dark)").matches) mode = "dark";
        d.setAttribute("data-seed", seed);
        if (mode) d.setAttribute("data-mode", mode);
        d.setAttribute("data-surface", surf);
      }} catch (e) {{}}
    }})();
  </script>
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=JetBrains+Mono:wght@400;500;600&family=Onest:wght@400..800&display=swap" rel="stylesheet" />
  <link rel="stylesheet" href="../styles.css?v={ASSET_VER}" />
  <link rel="stylesheet" href="../storefront.css?v={ASSET_VER}" />
  <style>
    .seo-main {{ padding-block: 28px 64px; max-width: 980px; }}
    .seo-crumb {{ display: flex; flex-wrap: wrap; gap: 8px; align-items: center; font-size: 13px; color: var(--md-ink-muted); margin-bottom: 18px; }}
    .seo-crumb a {{ color: var(--md-primary); font-weight: 600; }}
    .seo-hero {{ display: grid; gap: 20px; padding: 26px; }}
    .seo-head {{ display: flex; flex-wrap: wrap; gap: 18px; align-items: center; }}
    .seo-head img {{ width: 72px; height: 72px; border-radius: 22px; flex-shrink: 0; }}
    .seo-head h1 {{ margin: 0 0 6px; font-size: clamp(24px, 4vw, 34px); line-height: 1.15; letter-spacing: -.03em; }}
    .seo-lead {{ margin: 0; font-size: 15px; line-height: 1.55; color: var(--md-ink-muted); max-width: 68ch; }}
    .seo-actions {{ display: flex; flex-wrap: wrap; gap: 10px; }}
    .seo-stats {{ display: grid; grid-template-columns: repeat(auto-fit, minmax(150px, 1fr)); gap: 10px; margin-top: 18px; }}
    .stat-card {{ padding: 14px 16px; display: flex; flex-direction: column; gap: 4px; }}
    .stat-label {{ font-size: 12px; color: var(--md-ink-muted); }}
    .stat-val {{ font-size: 14px; overflow-wrap: anywhere; }}
    .seo-section {{ margin-top: 28px; }}
    .seo-section h2 {{ margin: 0 0 14px; font-size: 21px; letter-spacing: -.02em; }}
    .seo-grid {{ display: grid; grid-template-columns: repeat(auto-fit, minmax(260px, 1fr)); gap: 12px; }}
    .seo-grid h3, .seo-stack h3 {{ margin: 0 0 8px; font-size: 16px; }}
    .seo-stack {{ display: grid; gap: 12px; }}
    .screens-row {{ display: grid; grid-template-columns: repeat(auto-fit, minmax(160px, 1fr)); gap: 12px; }}
    .screens-row img {{ width: 100%; height: auto; display: block; border-radius: 16px; }}
    .sha-row {{ display: flex; flex-wrap: wrap; gap: 10px; align-items: center; justify-content: space-between; margin-top: 8px; }}
    .sha-code {{ font-family: 'JetBrains Mono', monospace; font-size: 12px; overflow-wrap: anywhere; word-break: break-all; white-space: normal; max-width: 100%; min-width: 0; }}
  </style>
  <script type="application/ld+json">{json.dumps(schema_app, ensure_ascii=False)}</script>
  <script type="application/ld+json">{json.dumps(schema_bc, ensure_ascii=False)}</script>
  <script type="application/ld+json">{json.dumps(schema_faq, ensure_ascii=False)}</script>
</head>
<body>
  <header class="top-bar-shell">
    <div class="container top-bar">
      <a href="../" class="brand" aria-label="HerStore — каталог">
        <span class="brand-icon hs-icon"><img src="../assets/icons/icon_herstore.svg" alt="" width="40" height="40" /></span>
        <span class="brand-meta">
          <span class="brand-name">HerStore</span>
          <span class="brand-domain">herstore.fun</span>
        </span>
      </a>
      <nav class="desktop-nav" aria-label="Приложения">
        <a href="../hermax/"{' aria-current="page"' if aid == 'hermax' else ''}>HerMax</a>
        <a href="../hermax-pc/"{' aria-current="page"' if aid == 'hermax-pc' else ''}>HerMax PC</a>
        <a href="../hergram/"{' aria-current="page"' if aid == 'hergram' else ''}>HerGram</a>
        <a href="../hertok/"{' aria-current="page"' if aid == 'hertok' else ''}>HerTok</a>
        <a href="../hertube/"{' aria-current="page"' if aid == 'hertube' else ''}>HerTube</a>
        <a href="../herlauncher/"{' aria-current="page"' if aid == 'herlauncher' else ''}>HerLauncher</a>
      </nav>
      <div class="bar-actions">
        <div id="surfaceSwitch" class="surface-switch" role="group" aria-label="Стиль оформления: Liquid Glass или Material You">
          <button type="button" class="surface-opt" data-surface-opt="glass" aria-pressed="false" title="Liquid Glass"><span class="ss-full">Liquid Glass</span><span class="ss-short">Glass</span></button>
          <button type="button" class="surface-opt is-active" data-surface-opt="md3" aria-pressed="true" title="Material You"><span class="ss-full">Material You</span><span class="ss-short">MD3</span></button>
        </div>
        <button id="modeBtn" class="icon-btn" type="button" aria-label="Переключить тему">
          <svg viewBox="0 0 24 24" width="20" height="20" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="4" /><path d="M12 2v2M12 20v2M4.93 4.93l1.41 1.41M17.66 17.66l1.41 1.41M2 12h2M20 12h2" /></svg>
        </button>
        <a class="tg-chip" href="https://t.me/HerDlz10" target="_blank" rel="noopener noreferrer">@HerDlz10</a>
      </div>
    </div>
  </header>

  <main class="container seo-main">
    <nav class="seo-crumb" aria-label="Навигация">
      <a href="../">HerStore</a>
      <span aria-hidden="true">/</span>
      <span>{esc(app['name'])}</span>
    </nav>

    <section class="surface-card seo-hero">
      <div class="seo-head">
        <img src="{esc(ICONS_FILE[aid])}" alt="{esc(app['name'])}" width="72" height="72" />
        <div>
          <h1>{esc(seo['h1'])}</h1>
          <p class="seo-lead">{esc(seo['lead'])}</p>
        </div>
      </div>
      <div class="seo-actions">
        <a class="m3-btn m3-btn-filled m3-btn-lg" href="{esc(app['apkUrl'])}" download>{primary_dl_label}</a>
        {variants_html}
        <a class="m3-btn m3-btn-tonal" href="{esc(app_url_js)}">Открыть отзывы в каталоге</a>
        {badge_btn}
        {mirror_btn}
        <a class="m3-btn m3-btn-outlined" href="{esc(app['repoUrl'])}" target="_blank" rel="noopener noreferrer">{repo_label}</a>
        <a class="m3-btn m3-btn-outlined" href="{esc(app['telegramUrl'])}" target="_blank" rel="noopener noreferrer">Канал {esc(app.get('telegramLabel', '@HerDlz10'))}</a>
      </div>
      {('''<div class="trust-callout is-unverified" style="margin-top:16px;">
        <div class="trust-callout-head">⚠️ ВАЖНО перед установкой HerMax — сначала поставьте пароль в MAX!</div>
        <div class="trust-callout-text"><strong>ДО удаления официального MAX</strong> зайдите в нём в <strong>Настройки → Безопасность → Пароль для входа</strong> и придумайте пароль (и желательно войдите в <code>web.max.ru</code>). Если удалить MAX без пароля, сервер самого MAX потребует <strong>Госуслуги</strong> даже при возврате на обычный MAX.<br /><strong>Мы не несём ответственности за ваши аккаунты при несоблюдении этой инструкции.</strong></div>
      </div>''' if aid == 'hermax' else '')}
    </section>

    <section class="seo-stats" aria-label="Характеристики сборки">
      {stats_html}
    </section>

    <section class="seo-section">
      <h2>Основные возможности</h2>
      <div class="seo-grid">{features_html}</div>
    </section>
    {screens_html}
    <section class="seo-section">
      <h2>История изменений</h2>
      <div class="seo-stack">{changelog_html}</div>
    </section>

    <section class="seo-section">
      <h2>{"Установка на Windows" if aid == "hermax-pc" else "Установка на Android"}</h2>
      <div class="surface-card">
        <ol class="plain-list">{install_lis}</ol>
      </div>
    </section>

    <section class="seo-section">
      <h2>Контрольная сумма SHA-256</h2>
      <div class="surface-card">
        <div class="sha-row">
          <code id="shaVal" class="sha-code">{esc(app['sha256'])}</code>
          <button id="copyShaBtn" class="m3-btn m3-btn-tonal" type="button">Копировать SHA-256</button>
        </div>
      </div>
    </section>

    <section class="seo-section">
      <h2>Частые вопросы</h2>
      <div class="seo-stack">{faq_cards}</div>
    </section>

    <section class="seo-section">
      <h2>Другие приложения HerStore</h2>
      <div class="seo-actions">{other_links}</div>
    </section>
  </main>

  <footer class="site-footer-shell">
    <div class="container site-footer" style="flex-direction:column;align-items:flex-start;gap:8px;">
      <div style="display:flex;flex-wrap:wrap;justify-content:space-between;width:100%;gap:12px;">
        <span>HerStore · @HerDlz10</span>
        <a href="../">Весь каталог</a>
      </div>
      <p style="margin:0;font-size:12px;line-height:1.45;color:var(--md-ink-muted);max-width:78ch;">Дисклеймер: HerStore и опубликованные модификации — независимые неофициальные проекты. Мы не связаны с ООО «Коммуникационная Платформа» (MAX), Госуслугами (ЕСИА), VK, Telegram, TikTok, YouTube или Google, не контролируем их серверы и не можем отключать проверки входа или восстанавливать доступ к аккаунтам.</p>
    </div>
  </footer>

  <script>
    (function () {{
      var btn = document.getElementById("modeBtn");
      if (btn) {{
        btn.addEventListener("click", function () {{
          var d = document.documentElement;
        var h = (window.location.hostname || "").toLowerCase();
        if ((h === "herstore-app.web.app" || h === "www.herstore.fun") && window.location.search.indexOf("noredirect") === -1) {{
          window.location.replace("https://herstore.fun" + window.location.pathname + window.location.search + window.location.hash);
          return;
        }}
          var next = d.getAttribute("data-mode") === "dark" ? "light" : "dark";
          d.setAttribute("data-mode", next);
          try {{ localStorage.setItem("herstore_mode", next); }} catch (e) {{}}
        }});
      }}
      var cBtn = document.getElementById("copyShaBtn");
      var shaEl = document.getElementById("shaVal");
      if (cBtn && shaEl) {{
        cBtn.addEventListener("click", function () {{
          navigator.clipboard && navigator.clipboard.writeText(shaEl.textContent.trim()).then(function () {{
            cBtn.textContent = "Скопировано";
          }}).catch(function () {{}});
        }});
      }}
    }})();
  </script>
  <script src="../surface.js?v={ASSET_VER}"></script>
</body>
</html>
"""


def build_ssr_grid(apps: list[dict]) -> str:
    cards = []
    for app in apps:
        aid = app["id"]
        cards.append(
            f'<article class="surface-card app-card is-available">'
            f'<div class="app-card-content">'
            f'<div class="app-title-wrap"><h3 class="app-name"><a href="{esc(aid)}/">{esc(app["name"])} · {esc(app["statusLabel"])}</a></h3>'
            f'<div class="app-base">{esc(app["base"])} · {esc(app["packageName"])}</div></div>'
            f'<p class="app-desc">{esc(app["shortDesc"])}</p>'
            f'<div class="app-meta-row card-tags"><span class="meta-pill">{esc(app["minAndroid"])}</span><span class="meta-pill">{esc(app["sizeMb"])}</span></div>'
            f'<div class="app-actions">'
            f'<a class="m3-btn m3-btn-filled grow" href="{esc(app["apkUrl"])}">{"Скачать Setup.exe" if aid == "hermax-pc" else "Скачать APK"}</a>'
            f'<a class="m3-btn m3-btn-tonal" href="{esc(aid)}/">Подробнее</a>'
            f'</div></div></article>'
        )
    return "\n        ".join(cards)


def main() -> None:
    catalog = json.loads(CATALOG_PATH.read_text(encoding="utf-8"))
    apps = catalog["apps"]

    for app in apps:
        out_dir = HERSTORE / app["id"]
        out_dir.mkdir(parents=True, exist_ok=True)
        (out_dir / "index.html").write_text(render_app_page(app, apps), encoding="utf-8", newline="\n")
        print("Wrote", out_dir / "index.html")

    # Update sitemap.xml with all 6 indexable pages
    urls = [f"{BASE_URL}/"] + [f"{BASE_URL}/{a['id']}/" for a in apps]
    url_nodes = "\n".join(
        f"  <url>\n    <loc>{u}</loc>\n    <lastmod>{TODAY}</lastmod>\n    <changefreq>daily</changefreq>\n    <priority>{'1.0' if i == 0 else '0.9'}</priority>\n  </url>"
        for i, u in enumerate(urls)
    )
    SITEMAP_PATH.write_text(
        f'<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n{url_nodes}\n</urlset>\n',
        encoding="utf-8",
        newline="\n",
    )
    print("Wrote", SITEMAP_PATH)

    # Update index.html: ItemList JSON-LD, SSR cards in #appsGrid, real hrefs in footer, and asset version
    idx_text = INDEX_PATH.read_text(encoding="utf-8")

    item_list = {
        "@context": "https://schema.org",
        "@type": "ItemList",
        "name": "HerStore — каталог приложений @HerDlz10",
        "itemListElement": [
            {
                "@type": "ListItem",
                "position": i + 1,
                "item": {
                    "@type": "SoftwareApplication",
                    "name": a["name"],
                    "softwareVersion": a["version"],
                    "fileSize": a["sizeMb"],
                    "operatingSystem": a["minAndroid"],
                    "applicationCategory": SEO_META[a["id"]]["category_schema"],
                    "description": a["shortDesc"],
                    "downloadUrl": a["apkUrl"],
                    "url": f"{BASE_URL}/{a['id']}/",
                    "offers": {"@type": "Offer", "price": "0", "priceCurrency": "RUB"},
                },
            }
            for i, a in enumerate(apps)
        ],
    }

    web_site = {
        "@context": "https://schema.org",
        "@type": "WebSite",
        "name": "HerStore",
        "alternateName": ["ХерСтор", "HerStore APK", "Сборки @HerDlz10"],
        "url": f"{BASE_URL}/",
        "inLanguage": "ru",
        "publisher": {
            "@type": "Organization",
            "name": "HerStore",
            "url": f"{BASE_URL}/",
            "logo": f"{BASE_URL}/assets/icons/icon_hermax_1024.png",
            "sameAs": [
                "https://t.me/HerDlz10",
                "https://github.com/10dlz",
                "https://herstore-app.web.app/",
                "https://herstore.pages.dev/",
            ],
        },
    }

    idx_text = re.sub(r'\s*<script type="application/ld\+json">.*?</script>', '', idx_text, flags=re.DOTALL)
    ld_blocks = (
        f'\n  <script type="application/ld+json">\n    {json.dumps(web_site, ensure_ascii=False)}\n  </script>'
        f'\n  <script type="application/ld+json">\n    {json.dumps(item_list, ensure_ascii=False)}\n  </script>\n'
    )
    idx_text = idx_text.replace('</head>', f'{ld_blocks}</head>', 1)

    # Sync homepage meta description, OG description, and hero collection labels with catalog.json
    summary_parts = ", ".join(f"{a['name']} {a['version']}" for a in apps[:-1]) + f" и {apps[-1]['name']} {apps[-1]['version']}"
    new_desc = f"HerStore (ХерСтор) — официальный каталог APK от @HerDlz10: {summary_parts}. Прямые ссылки, исходники, проверка VirusTotal и SHA-256."
    idx_text = re.sub(
        r'<meta name="description" content="[^"]*" />',
        f'<meta name="description" content="{esc(new_desc)}" />',
        idx_text,
        count=1,
    )
    idx_text = re.sub(
        r'<meta property="og:description" content="[^"]*" />',
        f'<meta property="og:description" content="{esc(new_desc)}" />',
        idx_text,
        count=1,
    )
    idx_text = re.sub(
        r'<meta name="keywords" content="[^"]*" />',
        '<meta name="keywords" content="HerStore, ХерСтор, HerMax, HerGram, HerTok, HerTube, HerLauncher, dlz10, скачать HerMax, скачать HerGram, скачать HerTok, скачать HerTube, скачать HerLauncher, Android APK, моды Android" />',
        idx_text,
        count=1,
    )
    for a in apps:
        idx_text = re.sub(
            rf'(data-release-label="{re.escape(a["id"])}">)v[^<]+(</span>)',
            rf'\1v{a["version"]}\2',
            idx_text,
        )

    ssr_block = (
        '<div id="appsGrid" class="apps-grid" aria-label="Приложения каталога">\n'
        '        <!-- SSR_GRID_START -->\n'
        f'        {build_ssr_grid(apps)}\n'
        '        <!-- SSR_GRID_END -->\n'
        '      </div>'
    )
    if '<!-- SSR_GRID_START -->' in idx_text:
        idx_text = re.sub(
            r'<div id="appsGrid" class="apps-grid" aria-label="Приложения каталога">.*?<!-- SSR_GRID_END -->\s*</div>',
            ssr_block,
            idx_text,
            count=1,
            flags=re.DOTALL,
        )
    else:
        idx_text = re.sub(
            r'<div id="appsGrid" class="apps-grid" aria-label="Приложения каталога">.*?</div>',
            ssr_block,
            idx_text,
            count=1,
            flags=re.DOTALL,
        )

    # Link footer app links cleanly to real SEO pages
    for a in apps:
        aid = a["id"]
        idx_text = idx_text.replace(f'<a href="#app={aid}">{a["name"]}</a>', f'<a href="{aid}/">{a["name"]}</a>')

    # Bump ONLY local CSS/JS ?v= query strings (never clobber .apk?v=270r2!)
    idx_text = re.sub(r'((?:styles|storefront)\.css|(?:surface|ui|messages|account-tools|app)\.js)\?v=\d+', rf'\1?v={ASSET_VER}', idx_text)

    # Remove unused eager Turnstile script from landing page head/body to improve Core Web Vitals
    idx_text = idx_text.replace('  <script src="https://challenges.cloudflare.com/turnstile/v0/api.js?render=explicit" async defer></script>\n', '')

    INDEX_PATH.write_text(idx_text, encoding="utf-8", newline="\n")
    print("Updated", INDEX_PATH)


if __name__ == "__main__":
    main()
