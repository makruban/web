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

## Дизайн-система

- `design/tokens.json`, `design/bundle.css` — копія з дизайн-системи byruban (джерело правди).
- `web/styles/tokens.css` — змінні обох тем; тема — атрибут `data-theme` на `<html>` (за замовчуванням темна, вибір відвідувача зберігається в браузері).
- `web/styles/bundle.css` — компоненти `br-` без змін.
- `web/styles/site.css` — шрифтові пари, базові стилі, вимкнення анімацій при зменшенні руху.
- `web/styles/fonts.css` і `web/fonts/` — шрифти woff2 з OFL.txt поруч.

**Шрифти міняються одним рядком:** `const fontPair` у `lib/constants/fonts.dart`
(`FontPair.arsenalGeist` або `FontPair.onestJetbrains`).

JetBrains Mono зібрано з офіційного релізу 2.304: у версіях з Google Fonts і Fontsource немає знака ₴.

## Структура

- `lib/pages/home.dart` — головна сторінка, складена з блоків.
- `lib/sections/` — блоки сторінки (01–12, шапка, підвал), перенесені з полотна.
- `lib/components/` — інтерактивні частини (`@client`): перемикач теми, «Ваш день», вкладки прикладів, живе демо, калькулятор, форма.
- `lib/data/chat_script.dart` — сценарій живого демо.
- `TODO.md` — усі плейсхолдери й незроблене до релізу.

- `lib/` — сторінки й компоненти на Dart.
- `web/` — файли, які копіюються в сайт як є:
  - `card.html` — візитка;
  - `privacy.html` — політика конфіденційності TripWise (адресу не змінювати);
  - `assets/` — зображення;
  - `CNAME` — домен byruban.com.
