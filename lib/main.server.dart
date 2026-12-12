/// Точка входу для збирання сторінок (виконується лише під час `jaspr build`).
library;

import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';

import 'app.dart';
import 'constants/theme.dart';
import 'main.server.options.dart';

void main() {
  Jaspr.initializeApp(options: defaultServerOptions);

  runApp(
    Document(
      lang: 'uk',
      title: '[Ім\'я Прізвище] — AI для вашого бізнесу',
      meta: {
        'description': '[Опис сторінки для пошуку й соцмереж]',
        'color-scheme': 'dark light',
      },
      head: [
        script(content: themeBootScript),
      // Шрифти потрібні вже на першому екрані — починаємо завантаження одразу.
      for (final href in preloadFonts)
        link(rel: 'preload', href: href, as: 'font', type: 'font/woff2', attributes: {'crossorigin': ''}),
        for (final href in stylesheets) link(rel: 'stylesheet', href: href),
      ],
      styles: globalStyles,
      body: const App(),
    ),
  );
}
