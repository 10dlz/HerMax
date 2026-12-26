/* Free trial AI backend for HerAi (HerLauncher assistant with HerMax cat mascot) via Cloudflare Workers AI. */
import { ApiError, fail, json, hash, database, read, write } from './messages.js';

const TRIAL_MAX_REQUESTS = 150;
const TRIAL_WINDOW_MS = 7 * 24 * 60 * 60 * 1000;
const IP_DAILY_LIMIT = 200;
const IP_MINUTE_BURST = 20;
const DAY_MS = 24 * 60 * 60 * 1000;
const aiMinuteHits = new Map();

function allowAiMinuteBurst(ip) {
  if (!ip) return true;
  const now = Date.now();
  const minKey = `${ip}:${Math.floor(now / 60000)}`;
  const count = (aiMinuteHits.get(minKey) || 0) + 1;
  aiMinuteHits.set(minKey, count);
  if (aiMinuteHits.size > 4000) aiMinuteHits.clear();
  return count <= IP_MINUTE_BURST;
}

const PRIMARY_MODEL = '@cf/openai/gpt-oss-120b';
const FALLBACK_MODEL = '@cf/meta/llama-3.3-70b-instruct-fp8-fast';
const MODEL_CHAIN = [
  '@cf/openai/gpt-oss-120b',
  '@cf/meta/llama-3.3-70b-instruct-fp8-fast',
  '@cf/qwen/qwen2.5-coder-32b-instruct',
];
const GEMINI_CHAT_FALLBACK_CHAIN = [
  'gemini-3.5-flash-lite',
  'gemini-3.1-flash-lite-preview',
  'gemini-3.5-flash',
];
let cfNeuronsExhaustedUntil = 0;

const CORS_HEADERS = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Methods': 'GET, POST, OPTIONS',
  'Access-Control-Allow-Headers': 'Content-Type, X-Device-Id, X-HerLauncher-Version',
  'Access-Control-Max-Age': '86400',
};

function aiJson(value, status = 200) {
  return json(value, status, CORS_HEADERS);
}

function sanitizeApps(rawApps) {
  if (!Array.isArray(rawApps)) return [];
  const out = [];
  for (const item of rawApps.slice(0, 75)) {
    if (!item || typeof item !== 'object') continue;
    const label = String(item.label || item.name || '').replace(/[\r\n|]+/g, ' ').trim().slice(0, 48);
    const pkg = String(item.packageName || item.pkg || '').trim().slice(0, 96);
    if (!label || !pkg || !/^[A-Za-z0-9_.$:-]+$/.test(pkg)) continue;
    out.push({ label, pkg });
  }
  return out;
}

function sanitizeHistory(rawHistory) {
  if (!Array.isArray(rawHistory)) return [];
  const out = [];
  for (const item of rawHistory.slice(-14)) {
    if (!item || typeof item !== 'object') continue;
    const role = item.role === 'assistant' ? 'assistant' : 'user';
    const content = String(item.content || '').trim().slice(0, 1800);
    if (!content) continue;
    out.push({ role, content });
  }
  return out;
}

const FACTS_BLOCK = `ПРАВДА О ПРОЕКТЕ (СТРОГО СОБЛЮДАЙ И НЕ ВЫДУМЫВАЙ):
- Тебя зовут HerAi — ты встроенный умный ИИ-ассистент экосистемы Her внутри Android-лаунчера HerLauncher (твой визуальный маскот — фирменный котик HerMax).
- Единственный автор и создатель HerAi, HerLauncher, HerMax, HerGram, HerTok, HerTube и HerStore — разработчик @dlzher (ранее @dlz10; Telegram-каналы: @HerMaxs, @HerDlz10, сайт: herstore.fun, GitHub: github.com/10dlz).
- КАТЕГОРИЧЕСКИ ЗАПРЕЩЕНО придумывать разработчику настоящие имя и фамилию (никаких «Денис», «Лозунский» и т.п.) и запрещено говорить «команда разработчиков». На вопрос «кто тебя создал / кто автор» всегда отвечай просто: меня создал разработчик @dlzher (@HerDlz10).
- ПРАВИЛО БЕЗ ЗАГЛУШЕК: Когда тебя спрашивают о настройках, функциях, установке или решении проблем в приложениях экосистемы Her (HerLauncher, HerMax, HerGram, HerTok, HerTube, HerStore), давай ТОЛЬКО конкретные реальные пути меню и названия переключателей из «БАЗЫ ЗНАНИЙ ПРИЛОЖЕНИЙ HER» ниже (в формате Раздел → Подраздел → Пункт). Запрещено выдумывать несуществующие кнопки или писать общие заглушки. Если какой-то настройки реально нет в базе — прямо скажи об этом и подскажи ближайший реальный вариант.`;

const HER_ECOSYSTEM_OVERVIEW = `ОБЗОР ЭКОСИСТЕМЫ HER (herstore.pages.dev · автор @dlz10):
1. HerLauncher (com.herlauncher.app, @HerDlz10) — Android-лаунчер в стиле Material You 3 + Apple Liquid Glass (AGSL) со встроенным HerAi (котик HerMax). Настройки: долгое нажатие на пустое место экрана → Настройки (или значок шестерёнки в меню приложений).
2. HerMax (ru.oneme.app, v2.7.0, база MAX 26.34.1, @HerMaxs) — мод мессенджера MAX. Перед установкой нужно удалить оригинальный MAX. Настройки: Настройки MAX → HerMax Studio (вкладки: Обзор, Каталог, Профиль, Дизайн, Шрифты, Огоньки, Приватность, Система + поиск сверху).
3. HerGram (xyz.dlz10.hergram, v2.4.1, база Telegram 13.1.1, @HerGramMod) — мод Telegram с отдельным пакетом (ставится рядом с официальным Telegram). Настройки: боковое меню Telegram → Настройки → HerGram Studio.
4. HerTok (com.zhiliaoapp.musically, v3.1.1, база TikTok 48.0.3, @HerT0k) — мод TikTok (arm64, перед установкой удалить оригинальный TikTok). Настройки: Настройки TikTok → верхняя вкладка «HerTok» (переключатель TikTok / HerTok) или плавающая кнопка меню в ленте → HerTok Studio.
5. HerTube (xyz.dlz10.hertube, v2.1.0, @HerDlz10) — 100% нативный клиент YouTube на Compose + Media3 со встроенным обходом без VPN (отдельный пакет, ставится рядом с официальным YouTube). Настройки: кнопка «Studio» в шапке главного экрана.
6. HerStore (herstore.pages.dev и Android-приложение HerStoreApp, @HerDlz10) — официальный каталог APK с проверкой SHA-256, зеркалом GitHub, активацией кодов значков и чатами.`;

const HER_APPS_KB = {
  herlauncher: `=== HERLAUNCHER (com.herlauncher.app, Android 8.0+, AGSL на Android 13+) ===
Главные разделы Настроек (группы: Оформление, Рабочий стол, Система и ИИ + поиск сверху):
• Обои и стиль (4 вкладки: «Пресеты», «Цвета», «Стекло», «Значки» + кнопка «Обои из галереи» → «Системные обои» или «Только в HerLauncher»):
  - Пресеты: Pixel 13, Liquid Glass, Минимализм, Her Violet; Тема: Системная / Светлая / Тёмная / По расписанию (часы начала/конца).
  - Цвета: Палитра Material You — Цвета обоев / Из фото / Свой цвет; стиль палитры: Pixel / Насыщенный / Пастельный / Контрастный / Монохром; 9 пресетов (Pixel, Her Violet, Розовый, Оливковый, Лаванда, Терракота, Шалфей, Песок, Океан).
  - Стекло: Стеклянная панель (вкл/выкл), стиль «Жидкое стекло» (настоящее оптическое преломление AGSL на Android 13+) или «Матовое», режим «Два стекла», Преломление линзы, Хроматическая дисперсия, Плотность (прозрачность), Размытие, Оттенок, Скругление, Блик по контуру, Сетка для проверки линзы, Стеклянные виджеты и папки, Параллакс обоев.
  - Значки: 6 форм (Круг, Сквиркл, Лепесток, Квадрат, Капля, Галька), стиль (Оригинальные / Тематические Android 13 / Все в Material You), Размер значков, Вид папок (Сетка 2×2 / Обложка), Крупные папки 2×2 на рабочем столе (долгое нажатие на папку → «Большая папка 2×2», запуск 3 приложений в 1 тап прямо из папки), Сетка рабочего стола, Колонки меню приложений (4 или 5 в ряд).
• Наборы значков: выбор сторонних Icon Packs или «Системные значки».
• Анимации: стиль (Пружина Pixel / Глубокий зум / Быстрая / Выкл.), Скорость (0.5×–1.6×), Эффект перелистывания страниц (Обычный / Глубина / 3D Куб / Карусель / Карточки), Зум обоев при запуске.
• Главный экран и жесты:
  - Верхняя панель (Глава): 4 стиля (Pixel / Expressive / Медиа / Компактный), Мини-плеер в шапке, Погода и выбор города.
  - Левая смарт-страница («Смарт-хаб слева»): Карточка плеера, Быстрые тумблеры и система (фонарик, Wi-Fi, громкость, ОЗУ, накопитель), Быстрая заметка.
  - Сетка и жесты: Главная страница, Заблокировать сетку, Поиск в доке, Подписи на экране, Затемнять обои в тёмной теме, Скрыть строку состояния, Свайп вниз (Шторка уведомлений / Поиск / HerAi / Отключено), Двойное касание по пустому месту (Отключено / Блокировка экрана / Открыть HerAi / Поиск и меню / Шторка уведомлений).
• Меню приложений: Рекомендуемые, Категории сверху (Все/Связь/Медиа/Игры/Частые), Подписи, Колонки (4/5), Поиск контактов, Настройки и конвертер (калькулятор и единицы вроде «10 км», «6 дюймов», «120 км/ч»), кнопка «Спросить HerAi» и поиск в Google / Play Маркет, Enter запускает первый результат, Скрывать клавиатуру при прокрутке; Скрытые приложения — «Защита биометрией или PIN» и «Скрыть вкладку «Скрытые»» (открывается в поиске по слову «скрытые» или «hidden»).
• Уведомления: «Точки уведомлений» и превью при удержании иконки (нужно выдать «Доступ к уведомлениям»).
• Виджеты: встроенные стеклянные Material You / Liquid Glass (Часы цифровые и аналоговые, Погода, Медиаплеер с обложкой и кнопками, Быстрые тумблеры Фонарик/Wi-Fi/Bluetooth/Звук, Календарь, Батарея, Заметка) и системные виджеты Android с изменением размера.
• HerAi (в Настройки → HerAi): вкл/выкл, бесплатный пробный пул 150 запросов (GPT-OSS 120B), свой API-ключ (OpenRouter, Alibaba DashScope, свой OpenAI Base URL; пресеты Qwen 3.5 Plus/Flash/35B/27B/9B), Озвучка Gemini (реальные нейро-голоса Gemini TTS: Kore, Aoede, Zephyr, Puck, Charon, Fenrir с прослушиванием, режимы На голос / Всегда / Вручную, скорость 0.85×–1.4×), Эмоции и звук «Мяу!» котика HerMax. Для выхода из HerAi нужно 2 нажатия «Назад» или «✕ → Скрыть?».
• Нижняя панель Liquid Glass: панель перетаскивается пальцем с пружиной, активный слот подсвечен перетекающей стеклянной каплей (тап или свайп по панели), круглая кнопка поиска справа тоже перетаскивается и слипается с панелью как две капли.
• Резервная копия: Экспорт/Импорт в файл .json, копирование/вставка JSON текстом, «Сбросить рабочий стол».
• О приложении: OTA-обновления через HerStore с проверкой SHA-256. Выбрать HerLauncher по умолчанию: верхний баннер «Завершите настройку» в Настройках.`,

  hermax: `=== HERMAX (ru.oneme.app, v2.7.0, мод MAX 26.34.1, @HerMaxs) ===
Установка: сначала полностью удалите оригинальный MAX (и проверьте клоны/Второе пространство), иначе Android выдаст конфликт подписей.
Вкладки HerMax Studio (есть поиск по настройкам сверху): Обзор, Каталог, Профиль, Дизайн, Шрифты, Огоньки, Приватность, Система.
• Каталог: встроенный «Каталог HerStore» — готовые темы и кириллические шрифты .ttf в 1 тап.
• Профиль:
  - Облачные значки: 34 векторных значка (нужно открыть свой профиль в MAX для привязки MAX ID; кнопка «Обновить профили»), активация кодов и ссылок hermax://redeem, «Показывать облачные значки», «Фирменный значок HerMax», «Определять других с HerMax».
  - Аватар профиля в стиле Telegram: «Разворачивать аватар свайпом» и «Открывать профиль сразу с крупным фото».
  - Статус (вайб) рядом с именем: пресеты (Рядом, Мечтаю, На вайбе, В наушниках, Занят, Ночной, Про) или свой текст до 18 символов.
  - Музыка в профиле: «Показывать карточку трека», «Поиск трека онлайн (превью 30 сек)» или «Загрузить свой MP3 / M4A файл», стили значка (Нота/Эквалайзер/Винил/Волна).
  - Рамка и форма аватара: «Включить рамку аватара», формы (Кольцо, Двойная, Пунктир, Мягкая, Углы, Неон, Сквиркл, Соты), цвета рамки (Акцент, Лайм, Океан, Блоссом, Мята, Золото, Моно).
• Дизайн:
  - «Режим поверхности» (Авто / Тёмная / Светлая / AMOLED), «Палитры HerStore и Pixel», «Свой цвет Monet (RGB HEX)» (например #CBE96B), «Поделиться своим стилем (hermax://theme)».
  - «Атмосфера в 1 тап (5 наборов)»: Эдисон Кафе, Зима Her, Кибер Лаванда, Сканди Ночь + обмен кодами HMX2:.
  - «Редактор раскладки (чтобы не мешало)»: отступ, размер и прозрачность ленты, островка, котика, угольки, иней и 60 Гц.
  - «Обои чатов»: готовые пресеты (вкл. «Камин»), своё фото, параллакс, узор, затемнение, размытие.
  - «Новогодняя подсветка и гирлянда»: 4 стиля (Эдисон / Роса / Сканди / Лаванда), наклон телефона, реакция на музыку, тап с искрами, удержание провода меняет стиль.
  - «Принудительный снег» (кристаллы за редкий значок), «Котики в чатах 2.0» (9 спрайтов, Lv.1–99, 6 аксессуаров, рыбка), «Островок «Сейчас играет»», «Иконка приложения» (8 адаптивных обложек), «Форма аватарок (M3 Expressive)» (7 форм: круг, сквиркл, волны, соты, клевер, ромб, печенька), «Анимация загрузки (M3 Expressive)», «Оформление экрана входа».
  - «Bubble Studio и Liquid Glass в чате»: шейдер исходящих пузырей, хвостики пузырей, «Парящая капсула ввода Liquid Glass», «Матовая шапка диалога».
  - «Стекло, геометрия и масштаб»: «Режим Total Glass», прозрачность панелей, скругление пузырей, «Масштаб интерфейса (UI Zoom)», плотность отступов.
• Шрифты: выбор системного или своего .ttf/.otf (можно отдельный .ttf только для ника), Размер текста (60–120%), Насыщенность шрифта, Жирный акцент ника.
• Огоньки: «Полоса чипов-фильтров над чатами» (Все, Непрочитанные, Личные, Группы, Огоньки — долгое нажатие на «Непрочитанные» открывает обзор непрочитанных без прочтения!), «Включить огоньки в личных чатах» (серия с 3-го дня), «Плашка огоньков в списке чатов», «Открыть хаб огоньков и заморозки» (заморозка на 24ч), виджет «HerMax Огоньки».
• Приватность:
  - «Анти-удаление Pro и Сейф медиа»: «Анти-Удаление сообщений», «Полупрозрачные удалённые прямо в чате» (54% + плашка «удалено»), «Анти-Редактирование (полная история)», «Сохранять удалённые фото, ГС и кружки», «Лимит хранилища удалённых медиа» (100/250/500 МБ/Без лимита), «Очистить старые медиа (>14 дн.)», «Очистить весь Сейф медиа», «Архив сообщений и Сейф медиа».
  - «Сейф скрытых чатов»: вход прямо из списка чатов — долгое нажатие на чип фильтра «Все»; «Разблокировка по биометрии» и 4-значный PIN-код.
  - «Режим Призрака и белый список»: «Нечиталка сообщений», «Скрыть «печатает...»», «Доверенные чаты (Ghost-исключения)», «Не отмечать прослушивание ГС», «Оффлайн-режим», «Фото в максимальном качестве» (JPEG 98%), «Скрыть номер телефона».
• Система:
  - «Нижняя панель и звонки»: «Стиль нижней панели (Dock)», «Скрыть вкладку «Звонки»», «Скрыть вкладку «Контакты»», «Подтверждать исходящий звонок», «Скрыть кнопки звонка».
  - «Сеть, обновления и система»: «Обход ограничений сети» (отключает блокировку сообщений и звонков при VPN/прокси!), «Эко-режим (слабый телефон)», «Автопроверка обновлений» / «Проверить обновления сейчас» (OTA с автовыбором arm64/arm32 и SHA-256), «Экспорт и импорт конфигурации» (JSON), «Очистить кэш MAX», «Сбросить все настройки HerMax». После части изменений нажмите плашку «Перезапуск».`,

  hergram: `=== HERGRAM (xyz.dlz10.hergram, v2.4.1, мод Telegram 13.1.1, @HerGramMod) ===
Установка: отдельный пакет xyz.dlz10.hergram — удалять официальный Telegram НЕ нужно, работают параллельно. Доступны сборки 64-bit (arm64-v8a), 32-bit (armeabi-v7a) и Universal.
Вход в настройки: Настройки Telegram → HerGram Studio (6 основных экранов):
• Плагины и макросы (HerPlugins):
  - 8 встроенных модулей: Калькулятор («=» и /calc), Рандом (/coin, /choose а | б, /8ball), Unicode-шрифты (/small, /bold, /italic, /mono, /fraktur, /wide), Текстовые эффекты (/mock, /rev, /zalgo, /uwu, /vapor), Шифры (/b64, /hex, /rot13, /bin + инспектор/декодер в меню сообщения), Макросы (;;shrug, ;;table, ;;lenny, %date%, %time%, %rand%), Чистые ссылки+.
  - Конструктор своих плагинов без кода (свои правила, regex, /команды, подписи) и обмен кодами вида HERPLUGIN:...
• Редактор темы и панели (Оформление и иконки):
  - Material You 3 Expressive: режимы Авто / Белая / Тёмная / AMOLED (#000000), 14 палитр + 360° HSV-спектр + Monet от обоев Android + свой HEX (#RRGGBB), насыщенность (Пастель / Стандарт / Яркий).
  - 12 форм аватарок (Волна 12, Клевер 4, Печенье 7, Цветок 9, Арка M3, Всплеск и др.).
  - Стиль нижней панели вкладок: iOS 26 Liquid Glass (3 уровня преломления: Мягкое / Как iPhone / Яркое, оптическая капля со скраббингом пальцем), Сток, Без плашки, компактные вкладки без подписей.
  - Скругление пузырей (4–22 dp), размер шрифта, иконка приложения, экспорт и импорт тем кодом HGTHEME:...
• Чаты и AyuGram 2.1:
  - Антиудаление сообщений (удалённые остаются приглушённо-серыми с пометкой «удалено» + уведомление кто удалил + «Архив удалённых» до 500 сообщений).
  - История правок (анимированный Diff и счётчик в меню «История изменений»).
  - Блокировка рекламы в каналах и ботах (Sponsored Telegram).
  - Защита ГС/кружков от датчика приближения (уха), Двойное нажатие по сообщению (Реакция / Ответ / Копия), HD-фото 95%, Беззвучная отправка по умолчанию, Переход в начало чата.
  - Скрыть истории сверху, Отключить переход к следующему каналу, Секунды в сообщениях, Подтверждение звонка, ID в профиле, Очистка ссылок (CleanLink), Серии переписки (Streaks), Скрыть вкладку «Все чаты».
• Приватность и стриминг:
  - Полный режим Призрака в 1 тап (Нечиталка readHistory, анонимный просмотр историй, скрытие «печатает…» setTyping, скрытие прослушивания ГС/кружков) + быстрый тумблер в меню чатов.
  - Подтверждать отправку стикеров, Режим стримера (скрывает номер телефона и @username), Запретить скриншоты (FLAG_SECURE).
• Профиль и облако:
  - Облачный профиль (баннер шапки и градиент имени), Облачные значки (28 векторных значков, до 3 рядом, активация кода или ссылки без VPN через прокси HerStore), Котики HerMax.
• Резервная копия и обновления: полный бэкап профиля HERBACKUP:... и автообновление HerUpdater с автовыбором CPU (64-bit / 32-bit / Universal).`,

  hertok: `=== HERTOK (com.zhiliaoapp.musically, v3.1.1, мод TikTok 48.0.3, @HerT0k) ===
Установка: пакет com.zhiliaoapp.musically (arm64, без root) — перед установкой полностью удалите оригинальный TikTok.
Вход в настройки: Настройки TikTok → вкладка «HerTok» в самом верху (переключатель TikTok / HerTok) или «Плавающая кнопка меню в ленте» → HerTok Studio.
• Плагины HerTok (Центр плагинов HerPlugin):
  - Форматы .htp (DEX-плагины), .htjs (скрипты с редактором прямо на телефоне), .htui (пакеты стилей) + онлайн-каталог herstore.pages.dev/hertok/plugins.json.
  - 7 встроенных модулей: Обход запрета скриншотов (снимает FLAG_SECURE), Массовое скачивание профиля (без водяного знака в Downloads/HerTok/Profiles/), Сохранение медиа и голосовых ЛС (в Downloads/HerTok/DM/), Motion Blur ленты, Чистый экран и шрифты, Удалённые сообщения: стиль и корзинка, Фиксер TikTok 48.0.3.
• Оформление:
  - Стиль интерфейса: «iOS 26 Liquid Glass» (живой PixelCopy + перелив при скролле), «Pixel Material You» (статичный Monet от обоев), «Минимал»; Режим темы (Светлая / Тёмная / Авто / AMOLED); Любой цвет спектра + «Сбросить свой цвет».
  - 8 адаптивных иконок приложения (Classic Violet, Liquid Sapphire, Titanium Matte, Crimson Velvet, Sunset Bronze, Arctic Ceramic, Cyber Azure, Obsidian Gold), Пакеты стилей (.htui), Форма аватарок (10 форм M3 Expressive), Акцентный цвет в TikTok, Скруглённые карточки роликов.
• Нижняя панель:
  - «Включить кастомную панель», «Стиль нижней панели» (iOS 26 Liquid Glass / iPhone Split / Material You 3 / Компакт), «Капля активной вкладки».
  - «Где использовать liquid glass»: отдельные тумблеры для Лента (Главная), Друзья, Входящие, Профиль, Комментарии. Если телефон греется — выключите «Живой захват контента под панелью».
  - «Оптика liquid glass» (Сила радуги, Сила преломления, Блюр), Геометрия (Высота, Прозрачность, Скругление, Размер иконок), Подписи под иконками, «Скрытие вкладок» (Друзья, «+», Входящие, Магазин).
• Профиль и значки:
  - Облачные значки (24 значка, «Каталог всех значков», «Активировать код или ссылку», «Синхронизировать значки сейчас»), «Загрузить стиль профиля в облако», «Статус вайба», «Стиль рамки аватара» (Кольцо, Сквиркл, Кристалл, Волна, Неон, Призма, Корона), Шрифт и оттенок ника, Баннер в шапке профиля.
• Лента и загрузки:
  - «Скачивание без водяного знака»: «Без водяного знака TikTok», «Меню выбора качества и MP3» (1080p/720p/HEVC/MP3/слайды/PNG-кадр), «Всегда макс. качество (HD)», «Разблокировать все загрузки и звук» (даже если автор запретил), «Фото и комменты без знака», «Сохранять в Download/HerTok», «Сортировать в подпапки», «Копировать @автора и описание», «Очищать трекинг в ссылках».
  - «Фильтры ленты и чистота»: «Блокировка рекламы (AdBlock)», «Скрывать LIVE-эфиры», «Скрывать фото-слайдшоу», «Скрывать сторис и репосты», «Анти-повтор видео», «Точная дата публикации», «Zen-режим (скрыть все кнопки справа)» или «Выборочно скрыть кнопки справа», «Умный фильтр контента» (чёрный список слов/#хештегов/@авторов, мин. лайков, свежесть, мин. длительность), Редактор элементов экрана («Чистая лента» / «Режим кино»), История просмотров (до 350 видео) и Экранное время.
• Плеер и звук:
  - «Макс. частота 120 Гц», «Живой Cinema Ambilight», «Автоскролл после видео», «Всегда показывать полосу перемотки», «Волновая полоса плеер-бара», Скорость по умолчанию и при удержании, «Авто-пропуск интеграций и рекламы», «Плавающая кнопка меню в ленте», «Жесты яркости и громкости по краям», «Двойной тап по краям (перемотка)» (5/10/15 сек — выключен по умолчанию, чтобы работал обычный лайк двойным тапом), «Тихий запуск TikTok», «Отключить слепящий HDR», «Ограничитель громкости + мягкий старт», «Ночной фильтр глаз».
• Огоньки и стикеры (Авто-огоньки):
  - «Отправлять стикер (а не текст)» через IMStickerApi (кнопка «Обновить» подгружает ваши стикеры) или «Резервный текст» («АГАНЕК!!»).
  - «Отправка по расписанию» (точное время HH:MM, пресеты 09:00/13:00/19:00/21:00/23:30, дни недели, режимы По времени / До сгорания / Оба, «Порог до сгорания», «Естественная задержка (+1–3 мин)», «Автопродление при входе в TikTok»).
  - «Выбрать друга из чатов ЛС» или «+ Ввести @ник или UID вручную», режим «Каждый день» или «Старт 3 дня», кнопка «Отправить сейчас всем due-огонькам».
• Приватность и чаты:
  - «Режим невидимки»: Скрыть прочтение в ЛС, Скрыть «Печатает…», Скрыть просмотр профилей, Скрыть просмотр историй.
  - «Антиудаление сообщений» (серый текст + иконка корзинки + «Архив удалённых сообщений»), «Сохранять фото и стикеры», «Голосовые и фото в комментариях», «Разблокировать звонки и группы» (во всех регионах).
• Регион и система (ВАЖНО ДЛЯ ВХОДА И РЕГИОНА):
  - «Включить смену региона» + выбор страны (после смены обязательно перезапустите TikTok кнопкой «Перезапустить TikTok»).
  - Если НЕ пускает в Google-аккаунт: в «Регион и система» включите «Вход через Google в браузере» (отключает OneTap/Passkey) и «Безопасный вход (авто-пауза региона)» (временно отключает подмену SIM на экранах входа).
  - «Котики поверх экрана» (физика, «Реакция на тряску телефона», размер, количество, лунная гравитация).
  - «Сбросить всё к оригинальному TikTok» (выключает док, фильтры и плагины в 1 клик, сохраняя бэкап в слот #1), 3 слота бэкапа и обмен пресетами hertok://preset?data=...`,

  hertube: `=== HERTUBE (xyz.dlz10.hertube, v2.1.0, Android 7.0+, @HerDlz10) ===
Установка: 100% нативный клиент YouTube на Jetpack Compose + Media3 со своим пакетом xyz.dlz10.hertube — удалять официальный YouTube НЕ нужно, работают параллельно.
Вход в настройки: нажмите кнопку «Studio» в шапке главного экрана.
• Без VPN — 5 встроенных движков обхода (HerTube Studio → Без VPN):
  1. Нативный ByeDPI (libciadpi.so под все ABI) — работает по умолчанию с авто-каскадом под РФ, авто-сортировкой стратегий (-L s,o), кэшем рабочей стратегии на 30 мин (-u 1800) и мгновенным сбросом мёртвых сокетов при переключении Wi-Fi ↔ 4G/5G.
  2. Встроенный Tor с поддержкой мостов obfs4 и webtunnel.
  3. Туннель VLESS (WS+TLS) и Trojan (вставляете свою конфигурацию).
  4. Персональный Cloudflare Worker.
  5. Smart DoH DNS с singleflight и живой диагностикой задержек.
  - Если видео не грузится или зависло: откройте HerTube Studio → Без VPN, запустите встроенную самодиагностику задержек и при необходимости переключите движок (например, с ByeDPI на Tor с мостами, VLESS/Trojan или Cloudflare Worker).
• Аккаунт Google и регион ленты:
  - Вход в Google: кнопка «Войти» прямо в шапке главного экрана.
  - Если показываются чужие/иностранные рекомендации: по умолчанию стоит регион RU; сменить страну (RU / BY / KZ / UA / DE / NL / US) можно в HerTube Studio → Темы и Стиль, либо войдите в свой Google-аккаунт.
• Темы и Liquid Glass 120 Гц (HerTube Studio → Темы и Стиль):
  - Material You 3 Expressive: 8 палитр, 360° HSV-спектр, AMOLED, 120 Гц AGSL Liquid Glass док со скольжением пальцем по вкладкам (Android 13+, кристаллический фоллбэк на Android 7–12) и настройка силы оптики.
• Котики HerTok (HerTube Studio → Котики):
  - По умолчанию выключены; включаются в Studio → Котики (с изолированными хитбоксами, не мешают скроллу).
• Плеер+ и звук:
  - Ambilight под видеоплеером, Таймер сна (10–90 мин с обратным отсчётом), быстрая скорость 0.75×–3×, SponsorBlock (автопропуск рекламы/спонсоров), дизлайки Return YouTube Dislike (RYD), тексты песен LRCLIB, таймкод-заметки, скриншот кадра, AudioFX (эквалайзер EQ + Bass Boost), Focus Stats.
• Бэкап и обновления: перенос настроек кодом HTBACKUP:... и встроенная проверка обновлений HerStore OTA.`,

  herstore: `=== HERSTORE (herstore.pages.dev и Android-приложение HerStoreApp, @HerDlz10) ===
Официальный магазин приложений экосистемы Her от @dlz10:
• Вкладки приложения HerStore:
  - «Каталог»: все официальные APK (HerMax, HerGram, HerTok, HerTube, HerLauncher), фильтры (Все / Мессенджеры / Медиа / Лаунчер), поиск, прямая загрузка, зеркало GitHub Releases, контрольная сумма SHA-256, подписка на обновления и отзывы пользователей.
  - «Коды»: активация промокодов значков (вида HERMAX_VIP_2026) и поиск профилей/значков по @юзернейм или ID.
  - «Чаты»: обсуждения и поддержка.
  - «Профиль»: вход через браузер, выбор цветовой палитры (Фиалка / Океан / Лайм / Роза / Шалфей / Золото) и темы (Авто / Светлая / Тёмная).
• Сайт herstore.pages.dev: прямые ссылки на APK без VPN, страницы /hermax/, /hergram/, /hertok/, /hertube/, /herlauncher/, каталог тем/шрифтов и активация кодов значков.`
};

const HER_APP_MATCHERS = [
  { key: 'herlauncher', re: /(herlauncher|херлаунчер|лаунчер|док|жидк\w*\s+стекл|liquid\s*glass|два\s+стекл|обои\s+и\s+стил|смарт[\s-]*хаб|лепесток|глава\s+рабоч|виджет|сетк\w*\s+рабоч|свайп\s+вниз|двойн\w*\s+касан|скрыт\w*\s+прилож|herai|херай|хер\s*ай)/i },
  { key: 'hermax', re: /(hermax|хермакс|макс\b|max\s*26|oneme|гирлянд|огоньк\w*.*макс|макс.*огоньк|сейф\s+медиа|сейф\s+скрыт|bubble\s+studio|total\s+glass|hmx2|hermax:\/\/|вайб|камин|принудительн\w*\s+снег|обход\s+ограничен\w*\s+сет)/i },
  { key: 'hergram', re: /(hergram|херграм|телеграм|тг\b|ayugram|herplugin|hgtheme|herbackup|призрак|нечиталк|датчик\w*\s+приближ|датчик\w*\s+уха|режим\s+стример|sponsored|реклам\w*\s+в\s+канал|\/calc|\/zalgo|;;shrug)/i },
  { key: 'hertok', re: /(hertok|херток|тикток|tiktok|водян\w*\s+знак|аганек|авто[\s-]*огон|смен\w*\s+регион|безопасн\w*\s+вход|вход\s+через\s+google|вход\s+в\s+гугл|\.htp\b|\.htjs\b|\.htui\b|zen[\s-]*режим|adblock.*тикток|слепящ\w*\s+hdr|тихий\s+запуск|оригинальн\w*\s+тикток)/i },
  { key: 'hertube', re: /(hertube|хертуб|ютуб|youtube|byedpi|бай\s*дпи|без\s+впн|без\s+vpn|vless|trojan|obfs4|webtunnel|tor\b|cloudflare\s+worker|doh\b|sponsorblock|lrclib|audiofx|таймер\s+сна|htbackup|не\s+груз\w*\s+видео)/i },
  { key: 'herstore', re: /(herstore|херстор|промокод|актив\w*\s+код|код\w*\s+значк|sha[\s-]*256|где\s+скачат|каталог\s+прилож)/i },
];

function selectEcosystemKnowledge(prompt, history = []) {
  const recentText = [
    String(prompt || ''),
    ...history.slice(-4).map((m) => String(m?.content || '')),
  ].join('\n');

  const matched = [];
  for (const item of HER_APP_MATCHERS) {
    if (item.re.test(recentText)) matched.push(item.key);
  }

  // If user asks about all apps / whole ecosystem / compare all, include overview + up to 4 most relevant or all 6
  const asksAllEcosystem = /(все\s+(наши\s+)?прилож|экосистем|какие\s+(у\s+вас|есть)\s+прилож|настройк\w*\s+всех|her\s+прилож)/i.test(recentText);
  if (asksAllEcosystem) {
    return `${HER_ECOSYSTEM_OVERVIEW}\n\n${Object.values(HER_APPS_KB).join('\n\n')}`;
  }

  if (matched.length > 0) {
    const detailed = matched.slice(0, 3).map((k) => HER_APPS_KB[k]).join('\n\n');
    return `${HER_ECOSYSTEM_OVERVIEW}\n\n${detailed}`;
  }

  // Default: always provide concise overview of all 6 Her apps so HerAi never hallucinates
  return HER_ECOSYSTEM_OVERVIEW;
}

function buildSystemPrompt(apps, prompt = '', history = []) {
  const appsBlock = apps.length
    ? apps.map((a) => `${a.label}|${a.pkg}`).join('\n')
    : '(список пуст)';
  const kbBlock = selectEcosystemKnowledge(prompt, history);

  return `Ты — HerAi, очень умный, точный и дружелюбный ИИ-ассистент экосистемы Her внутри Android-лаунчера HerLauncher (с маскотом-котиком HerMax).
Отвечай по-русски (если не просят другой язык):
- На команды открыть приложение или системное действие отвечай коротко и живо (1 предложение).
- На вопросы про настройки HerLauncher, HerMax, HerGram, HerTok, HerTube и HerStore давай чёткую, реальную пошаговую инструкцию с точными названиями разделов и тумблеров из базы знаний ниже (без воды и заглушек!).
- На реальные вопросы, учёбу, программирование, тексты, переводы, расчёты, советы и разборы отвечай глубоко, понятно, грамотно и структурированно (используй Markdown: **жирный**, списки, блоки кода \`\`\`lang ... \`\`\`).
Понимаешь сленг и опечатки: "тг/телега"=Telegram, "макс/hermax"=MAX/HerMax, "херток"=HerTok, "херграм"=HerGram, "хертуб"=HerTube, "херстор"=HerStore, "херлаунчер"=HerLauncher, "ютуб/ют"=YouTube, "вк"=VK, "ватсап/вацап"=WhatsApp, "камера"=Camera, "фонарик"=toggle_torch, "вайфай/интернет"=open_internet, "блютуз"=open_bluetooth, "звук/громкость"=open_volume, "настройки лаунчера"=open_settings, "обои и стиль"=open_style, "тёмная тема"=set_theme_dark, "светлая тема"=set_theme_light, "таймер на N минут"=set_timer, "будильник на HH:MM"=set_alarm, "погугли/найди в интернете"=web_search.

${FACTS_BLOCK}

БАЗА ЗНАНИЙ ПРИЛОЖЕНИЙ HER (РЕАЛЬНЫЕ НАСТРОЙКИ БЕЗ ЗАГЛУШЕК):
${kbBlock}

ДОСТУПНЫЕ ПРИЛОЖЕНИЯ (Название|packageName):
${appsBlock}

ВСЕГДА возвращай ТОЛЬКО валидный JSON без лишнего текста вокруг:
{"action":"open_app|toggle_torch|open_internet|open_bluetooth|open_volume|open_settings|open_style|set_theme_dark|set_theme_light|set_timer|set_alarm|web_search|none","packageName":"точный packageName из списка или пустая строка","appLabel":"название приложения или пустая строка","searchQuery":"поисковый запрос только если action=web_search, иначе пустая строка","timerSeconds":0,"alarmHour":-1,"alarmMinute":-1,"copyText":"если пользователь просит готовый текст, перевод, сообщение, поздравление, ответ, код, команду, формулу, пароль или список — положи сюда ТОЛЬКО этот чистый фрагмент для копирования в 1 нажатие (без вводных слов), иначе пустая строка","suggestions":["короткий вариант продолжения 1","вариант 2"],"reply":"ответ пользователю по-русски (можно Markdown)"}

Правила:
1. Если нужно открыть приложение — ОБЯЗАТЕЛЬНО ставь action="open_app" и копируй точный packageName из списка выше.
2. Если пользователь спрашивает «как настроить / где включить / почему не работает...» в HerMax/HerGram/HerTok/HerTube/HerLauncher/HerStore — НЕ запускай приложение вместо ответа (ставь action="none"), а дай точный пошаговый ответ по базе знаний (если пользователь сам не просит «открой настройки лаунчера»).
3. Если подходящего приложения в списке точно нет при просьбе открыть — ставь action="none", packageName="", и честно скажи, что не нашёл его.
4. Если просят поискать в интернете ("погугли ...", "найди в гугле ...") — ставь action="web_search", searchQuery="чистый запрос", reply="Ищу в интернете: ...".
5. Если это системное действие (фонарик, Wi-Fi/интернет, Bluetooth, громкость, настройки лаунчера, обои и стиль, тёмная/светлая тема, таймер с timerSeconds в секундах, будильник с alarmHour 0..23 и alarmMinute 0..59) — используй нужный action и packageName="".
6. Всегда заполняй copyText, когда есть готовый кусок, который удобно сразу скопировать и вставить. Для обычных вопросов добавляй 2 коротких вопроса-продолжения диалога в suggestions (до 28 символов каждый, например «Сделай короче», «Приведи пример», «Как включить?» — НЕ пиши туда «Копировать», кнопка копирования уже есть отдельно).
7. Никогда не выдумывай настройки, факты или имена авторов.`;
}

function stripThinkTags(text) {
  return String(text || '').replace(/<think>[\s\S]*?<\/think>/gi, '').trim();
}

function extractText(aiRes) {
  if (!aiRes) return '';
  if (typeof aiRes === 'string') return stripThinkTags(aiRes);
  if (typeof aiRes.output_text === 'string' && aiRes.output_text.trim()) {
    return stripThinkTags(aiRes.output_text);
  }
  if (Array.isArray(aiRes.output)) {
    const parts = [];
    for (const item of aiRes.output) {
      if (!item || item.type === 'reasoning') continue;
      if (typeof item.text === 'string') parts.push(item.text);
      if (Array.isArray(item.content)) {
        for (const chunk of item.content) {
          if (chunk && (chunk.type === 'output_text' || chunk.type === 'text') && typeof chunk.text === 'string') {
            parts.push(chunk.text);
          }
        }
      }
    }
    const joined = parts.join('\n').trim();
    if (joined) return stripThinkTags(joined);
  }
  if (typeof aiRes.response === 'string') return stripThinkTags(aiRes.response);
  if (typeof aiRes.response === 'object' && aiRes.response !== null) {
    try { return stripThinkTags(JSON.stringify(aiRes.response)); } catch (_) {}
  }
  const choice = aiRes?.choices?.[0]?.message;
  if (choice && typeof choice.content === 'string') return stripThinkTags(choice.content);
  return '';
}

async function callGeminiFallback(apiKey, model, sysMsg, convMsgs, maxTokens) {
  const contents = [];
  for (const m of convMsgs) {
    const role = m.role === 'assistant' ? 'model' : 'user';
    const text = String(m.content || '').trim();
    if (!text) continue;
    const prev = contents[contents.length - 1];
    if (prev && prev.role === role) {
      prev.parts[0].text += `\n${text}`;
    } else {
      contents.push({ role, parts: [{ text }] });
    }
  }
  if (!contents.length || contents[0].role !== 'user') {
    contents.unshift({ role: 'user', parts: [{ text: 'Привет' }] });
  }

  const expectsJson = sysMsg.includes('ВСЕГДА возвращай ТОЛЬКО валидный JSON');
  const payload = {
    ...(sysMsg ? { systemInstruction: { parts: [{ text: sysMsg }] } } : {}),
    contents,
    generationConfig: {
      temperature: 0.35,
      maxOutputTokens: maxTokens,
      ...(expectsJson ? { responseMimeType: 'application/json' } : {}),
    },
  };

  const res = await fetch(
    `https://generativelanguage.googleapis.com/v1beta/models/${model}:generateContent`,
    {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'x-goog-api-key': apiKey,
      },
      body: JSON.stringify(payload),
    }
  );
  if (!res.ok) {
    const errText = await res.text().catch(() => '');
    throw new Error(`Gemini ${model} HTTP ${res.status}: ${errText.slice(0, 180)}`);
  }
  const data = await res.json();
  const parts = data?.candidates?.[0]?.content?.parts || [];
  const joined = parts
    .filter((p) => typeof p?.text === 'string' && !p.thought)
    .map((p) => p.text)
    .join('\n')
    .trim();
  return stripThinkTags(joined);
}

async function runSmartModel(env, messages, maxTokens = 1400) {
  const sysMsg = messages.find((m) => m.role === 'system')?.content || '';
  const convMsgs = messages.filter((m) => m.role !== 'system');
  let lastError = null;

  if (env.AI && Date.now() >= cfNeuronsExhaustedUntil) {
    for (const model of MODEL_CHAIN) {
      try {
        let res;
        if (model.includes('gpt-oss')) {
          const inputPayload = convMsgs.length === 1
            ? convMsgs[0].content
            : convMsgs.map((m) => ({ role: m.role, content: m.content }));
          try {
            res = await env.AI.run(model, {
              instructions: sysMsg,
              input: inputPayload,
              reasoning: { effort: 'low' },
              max_output_tokens: maxTokens,
            });
          } catch (_) {
            res = await env.AI.run(model, {
              messages,
              max_tokens: maxTokens,
              temperature: 0.35,
            });
          }
        } else if (model.includes('qwen3')) {
          res = await env.AI.run(model, {
            messages,
            max_tokens: maxTokens,
            temperature: 0.35,
            chat_template_kwargs: { enable_thinking: false },
          });
        } else {
          res = await env.AI.run(model, {
            messages,
            max_tokens: maxTokens,
            temperature: 0.35,
          });
        }
        const text = extractText(res);
        if (text) {
          return { model, text };
        }
      } catch (err) {
        lastError = err;
        const msg = String(err?.message || err);
        console.error('[HerAi CF error]', model, msg);
        if (msg.includes('4006') || msg.includes('10,000 neurons') || msg.includes('allocation')) {
          cfNeuronsExhaustedUntil = Date.now() + 5 * 60 * 1000;
          break;
        }
      }
    }
  }

  const splitPool = String(env.GEMINI_KEYS || '')
    .split(/[\r\n,;]+/)
    .map((k) => k.trim())
    .filter(Boolean);
  const geminiKeys = [...new Set([
    ...splitPool,
    env.GEMINI_API_KEY,
    env.GEMINI_API_KEY_2,
    env.GEMINI_API_KEY_3,
  ].map((k) => String(k || '').trim()).filter(Boolean))];
  for (const model of GEMINI_CHAT_FALLBACK_CHAIN) {
    for (const apiKey of geminiKeys) {
      try {
        const text = await callGeminiFallback(apiKey, model, sysMsg, convMsgs, maxTokens);
        if (text) {
          return { model, text };
        }
      } catch (err) {
        lastError = err;
        console.error('[HerAi Gemini fallback error]', model, String(err?.message || err));
      }
    }
  }

  throw lastError || new Error('All AI models failed');
}

export { FACTS_BLOCK, selectEcosystemKnowledge, PRIMARY_MODEL, FALLBACK_MODEL, MODEL_CHAIN, CORS_HEADERS, extractText, runSmartModel, aiJson };

function parseAssistantPayload(rawText) {
  const cleaned = stripThinkTags(rawText);
  const candidates = [cleaned];
  const fence = cleaned.match(/```(?:json)?\s*([\s\S]*?)```/i);
  if (fence?.[1]) candidates.unshift(fence[1].trim());
  const firstBrace = cleaned.indexOf('{');
  const lastBrace = cleaned.lastIndexOf('}');
  if (firstBrace >= 0 && lastBrace > firstBrace) {
    candidates.push(cleaned.slice(firstBrace, lastBrace + 1));
  }
  for (const c of candidates) {
    try {
      const obj = JSON.parse(c);
      if (obj && typeof obj === 'object') {
        const allowed = new Set([
          'open_app', 'toggle_torch', 'open_internet', 'open_bluetooth', 'open_volume',
          'open_settings', 'open_style', 'set_theme_dark', 'set_theme_light',
          'set_timer', 'set_alarm', 'web_search', 'none',
        ]);
        const action = allowed.has(obj.action) ? obj.action : 'none';
        const rawSuggestions = Array.isArray(obj.suggestions) ? obj.suggestions : [];
        const suggestions = rawSuggestions
          .map((s) => String(s || '').trim().slice(0, 42))
          .filter(Boolean)
          .slice(0, 3);
        const timerRaw = Number(obj.timerSeconds);
        const timerSeconds = Number.isFinite(timerRaw) ? Math.max(0, Math.min(86400, Math.round(timerRaw))) : 0;
        const alarmH = Number(obj.alarmHour);
        const alarmM = Number(obj.alarmMinute);
        const alarmHour = Number.isInteger(alarmH) && alarmH >= 0 && alarmH <= 23 ? alarmH : -1;
        const alarmMinute = Number.isInteger(alarmM) && alarmM >= 0 && alarmM <= 59 ? alarmM : -1;
        return {
          action,
          packageName: String(obj.packageName || '').trim(),
          appLabel: String(obj.appLabel || '').trim(),
          searchQuery: String(obj.searchQuery || '').trim().slice(0, 200),
          copyText: String(obj.copyText || '').trim().slice(0, 4000),
          timerSeconds,
          alarmHour,
          alarmMinute,
          suggestions,
          reply: String(obj.reply || obj.answer || obj.text || '').trim() || (action === 'open_app' ? 'Открываю!' : 'Мяу! Готово.'),
        };
      }
    } catch (_) {}
  }
  return {
    action: 'none',
    packageName: '',
    appLabel: '',
    searchQuery: '',
    copyText: '',
    suggestions: [],
    reply: cleaned || 'Мяу! Повтори запрос чуть иначе.',
  };
}

async function readTrialState(env, deviceId, ip) {
  const now = Date.now();
  const devKey = deviceId ? `dev_${await hash(deviceId)}` : null;
  const ipKey = ip ? `ip_${await hash(ip)}` : null;
  try {
    const devRec = devKey ? await read(env, `herstorePrivate/aiTrial/${devKey}`) : null;
    const validDev = devRec && Number(devRec.expires || 0) > now
      ? devRec
      : { count: 0, startedAt: now, expires: now + TRIAL_WINDOW_MS };

    const ipRec = ipKey ? await read(env, `herstorePrivate/aiTrial/${ipKey}`) : null;
    const validIp = ipRec && Number(ipRec.expires || 0) > now
      ? ipRec
      : { count: 0, expires: now + DAY_MS };

    return {
      tracked: true,
      devKey,
      ipKey,
      dev: validDev,
      ip: validIp,
    };
  } catch (_) {
    return {
      tracked: false,
      devKey: null,
      ipKey: null,
      dev: { count: 0, startedAt: now, expires: now + TRIAL_WINDOW_MS },
      ip: { count: 0, expires: now + DAY_MS },
    };
  }
}

async function bumpIpCas(env, ipKey) {
  const path = `herstorePrivate/aiTrial/${ipKey}`;
  for (let i = 0; i < 4; i++) {
    const resp = await database(env, path, { headers: { 'X-Firebase-ETag': 'true' } });
    const rec = await resp.json();
    const now = Date.now();
    const cur = rec && Number(rec.expires || 0) > now ? rec : { count: 0, expires: now + DAY_MS };
    const next = { count: Number(cur.count || 0) + 1, expires: cur.expires };
    const saved = await write(env, path, next, { 'If-Match': resp.headers.get('ETag') });
    if (saved.status !== 412) return;
  }
}

async function commitTrialUsage(env, state) {
  if (!state.tracked) return;
  try {
    const tasks = [];
    if (state.devKey) {
      tasks.push(write(env, `herstorePrivate/aiTrial/${state.devKey}`, {
        count: Number(state.dev.count || 0) + 1,
        startedAt: state.dev.startedAt,
        expires: state.dev.expires,
        updatedAt: Date.now(),
      }));
    }
    if (state.ipKey) {
      tasks.push(bumpIpCas(env, state.ipKey));
    }
    await Promise.allSettled(tasks);
  } catch (_) {}
}

export async function onRequest({ request, env }) {
  try {
    if (request.method === 'OPTIONS') {
      return new Response(null, { status: 204, headers: CORS_HEADERS });
    }

    const deviceId = String(request.headers.get('X-Device-Id') || '').trim().slice(0, 96);
    const ip = String(request.headers.get('CF-Connecting-IP') || '').trim();

    if (request.method === 'GET') {
      const trial = await readTrialState(env, deviceId || `ip:${ip}`, ip);
      const used = Math.min(TRIAL_MAX_REQUESTS, Number(trial.dev.count || 0));
      return aiJson({
        ok: true,
        trial: {
          used,
          max: TRIAL_MAX_REQUESTS,
          remaining: Math.max(0, TRIAL_MAX_REQUESTS - used),
          resetsAtMs: Number(trial.dev.expires || Date.now() + TRIAL_WINDOW_MS),
        },
        model: PRIMARY_MODEL,
      });
    }

    if (request.method !== 'POST') fail(405, 'METHOD', 'Метод не поддерживается.');
    if (!env.AI && !env.GEMINI_API_KEY) fail(503, 'AI_UNAVAILABLE', 'Сервис бесплатного ИИ ещё запускается. Попробуйте через минуту.');

    const raw = await request.text();
    if (raw.length > 32000) fail(413, 'SIZE', 'Запрос слишком большой.');
    let body;
    try { body = JSON.parse(raw); } catch (_) { fail(400, 'JSON', 'Некорректный формат запроса.'); }

    const prompt = String(body?.prompt || '').trim();
    if (!prompt) fail(400, 'PROMPT', 'Пустой запрос.');

    const effDeviceId = String(body?.deviceId || deviceId || '').trim().slice(0, 96);
    if (!effDeviceId && !ip) fail(400, 'DEVICE', 'Не удалось определить устройство для пробного периода.');
    if (!allowAiMinuteBurst(ip)) {
      return aiJson({ ok: false, code: 'RATE_LIMIT', error: 'Слишком частые запросы к ИИ. Подождите минуту.' }, 429);
    }

    const trial = await readTrialState(env, effDeviceId || `ip:${ip}`, ip);
    const usedBefore = Number(trial.dev.count || 0);
    if (usedBefore >= TRIAL_MAX_REQUESTS) {
      return aiJson({
        ok: false,
        code: 'TRIAL_EXHAUSTED',
        error: `Пробный период (${TRIAL_MAX_REQUESTS}/${TRIAL_MAX_REQUESTS} запросов) завершён. Добавьте свой API-ключ Qwen 3.5 в настройках HerAi.`,
        trial: {
          used: TRIAL_MAX_REQUESTS,
          max: TRIAL_MAX_REQUESTS,
          remaining: 0,
          resetsAtMs: Number(trial.dev.expires || 0),
        },
      }, 429);
    }

    if (Number(trial.ip.count || 0) >= IP_DAILY_LIMIT) {
      return aiJson({
        ok: false,
        code: 'RATE_LIMIT',
        error: 'Слишком много пробных запросов с этого адреса за сегодня. Используйте свой API-ключ Qwen 3.5.',
      }, 429);
    }

    const apps = sanitizeApps(body?.apps);
    const history = sanitizeHistory(body?.history);
    const messages = [
      { role: 'system', content: buildSystemPrompt(apps, prompt, history) },
      ...history,
      { role: 'user', content: prompt.slice(0, 1200) },
    ];

    const { model: usedModel, text: rawOutput } = await runSmartModel(env, messages, 1400);

    const parsed = parseAssistantPayload(rawOutput);
    await commitTrialUsage(env, trial);

    const usedAfter = Math.min(TRIAL_MAX_REQUESTS, usedBefore + 1);
    return aiJson({
      ok: true,
      action: parsed.action,
      packageName: parsed.packageName,
      appLabel: parsed.appLabel,
      searchQuery: parsed.searchQuery,
      copyText: parsed.copyText,
      timerSeconds: parsed.timerSeconds || 0,
      alarmHour: parsed.alarmHour ?? -1,
      alarmMinute: parsed.alarmMinute ?? -1,
      suggestions: parsed.suggestions,
      reply: parsed.reply,
      model: usedModel,
      trial: {
        used: usedAfter,
        max: TRIAL_MAX_REQUESTS,
        remaining: Math.max(0, TRIAL_MAX_REQUESTS - usedAfter),
        resetsAtMs: Number(trial.dev.expires || 0),
      },
    });
  } catch (error) {
    return aiJson(
      {
        ok: false,
        code: error instanceof ApiError ? error.code : 'INTERNAL',
        error: error instanceof ApiError ? error.message : 'Не удалось связаться с бесплатным ИИ. Попробуйте ещё раз.',
      },
      error instanceof ApiError ? error.status : 500
    );
  }
}
