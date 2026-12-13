# byruban.com

Сайт byruban.com на [Jaspr](https://jaspr.site) (Dart), статичний режим.

- Гілка `main` — релізи, з неї публікується byruban.com.
- Гілка `development` — розробка. Реліз — це PR з `development` у `main`.

## Що потрібно

- Dart SDK 3.13.x (Jaspr 0.23.5 поки не сумісний з Dart 3.14).
- `dart pub global activate jaspr_cli 0.23.5`

## Запуск і збирання

```sh
dart pub get
jaspr serve   # http://localhost:8080
jaspr build   # готовий сайт у build/jaspr/
```

## Публікація

Workflow `.github/workflows/site.yml`:

- push або PR у `development` — сайт лише збирається (перевірка);
- push у `main` — збирається й публікується на byruban.com, **лише якщо** змінна репозиторію `PAGES_DEPLOY` = `true`.
  Поки змінної немає, публікація пропускається.

Перший реліз:

1. Settings → Pages → Source: «GitHub Actions» (зараз — «Deploy from a branch», `main`). Custom domain byruban.com має лишитися.
2. Settings → Secrets and variables → Actions → Variables: `PAGES_DEPLOY` = `true`.
3. PR з `development` у `main`, злиття.

Порядок важливий: якщо злити в `main` до кроку 1, GitHub Pages опублікує сирі файли репозиторію замість зібраного сайту.
Стара версія — мітка `v1` на коміті 174436e.

## Дизайн-система

- `design/tokens.json`, `design/bundle.css` — копія з дизайн-системи byruban (джерело правди).
- `web/styles/tokens.css` — змінні обох тем; тема — атрибут `data-theme` на `<html>` (за замовчуванням темна, вибір відвідувача зберігається в браузері).
- `web/styles/bundle.css` — компоненти `br-` без змін.
- `web/styles/site.css` — базові стилі, вимкнення анімацій при зменшенні руху.
- `web/styles/page.css` — стилі сторінки з полотна.
- `web/styles/fonts.css` і `web/fonts/` — шрифти woff2 з OFL.txt поруч.

**Шрифти:** Onest + JetBrains Mono, по одному легкому файлу woff2 (латиниця, українська абетка, ʼ ₴ №, вага 400–700),
завантажуються заздалегідь через preload. Перезібрати: `python3 tool/subset_fonts.py` (інструкція в самому скрипті).
JetBrains Mono береться з офіційного релізу 2.304: у версіях з Google Fonts і Fontsource немає знака ₴.

## Структура

- `lib/pages/home.dart` — головна сторінка, складена з блоків.
- `lib/sections/` — блоки сторінки (01–12, шапка, підвал), перенесені з полотна.
- `lib/components/` — інтерактивні частини (`@client`): перемикач теми, «Ваш день», вкладки прикладів, живе демо, калькулятор, форма.
- `lib/data/chat_script.dart` — сценарій живого демо.
- `ROADMAP.md` — що плануємо зробити і що вже зроблено.
- `TODO.md` — усі плейсхолдери й незроблене до релізу.

- `lib/` — сторінки й компоненти на Dart.
- `worker/` — посередник (Cloudflare Worker), що пересилає заявки з форми в Telegram. Розгортається окремо від сайту: `worker/README.md`.
- `web/` — файли, які копіюються в сайт як є:
  - `card.html` — візитка, яку відкриває QR-код на надрукованих візитках (адресу /card не змінювати); стилі — `styles/card.css`;
  - `privacy.html` — політика конфіденційності TripWise (адресу не змінювати);
  - `assets/` — зображення;
  - `CNAME` — домен byruban.com.
