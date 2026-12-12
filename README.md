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

## Структура

- `lib/` — сторінки й компоненти на Dart.
- `web/` — файли, які копіюються в сайт як є:
  - `card.html` — візитка;
  - `privacy.html` — політика конфіденційності TripWise (адресу не змінювати);
  - `assets/` — зображення;
  - `CNAME` — домен byruban.com.
