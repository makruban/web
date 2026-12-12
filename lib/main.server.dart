/// Точка входу для збирання сторінок (виконується лише під час `jaspr build`).
library;

import 'package:jaspr/server.dart';

import 'app.dart';
import 'constants/theme.dart';
import 'main.server.options.dart';

void main() {
  Jaspr.initializeApp(options: defaultServerOptions);

  runApp(Document(
    lang: 'uk',
    title: 'byruban.com',
    meta: {
      'description': '[Опис сторінки для пошуку й соцмереж]',
    },
    styles: globalStyles,
    body: const App(),
  ));
}
