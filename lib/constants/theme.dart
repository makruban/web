import 'package:jaspr/dom.dart';

/// Таблиці стилів сайту в порядку підключення:
/// шрифти → токени дизайн-системи → компоненти br- → базові стилі сайту.
const stylesheets = [
  'styles/fonts.css',
  'styles/tokens.css',
  'styles/bundle.css',
  'styles/site.css',
  'styles/page.css',
  'styles/day.css',
  'styles/nav.css',
  'styles/sleep.css',
  'styles/screens.css',
];

/// Шрифти, які браузер завантажує заздалегідь (див. web/styles/fonts.css).
const preloadFonts = [
  'fonts/onest/onest.woff2',
  'fonts/jetbrains-mono/jetbrains-mono.woff2',
];

/// Тема за замовчуванням — темна. Вибір відвідувача зберігається в браузері.
const defaultTheme = 'dark';
const themeStorageKey = 'byruban-theme';

/// Скрипт у `<head>`: застосовує збережену тему ще до показу сторінки,
/// щоб світла тема не блимала темною при завантаженні.
const themeBootScript =
    '''
document.documentElement.classList.add('js');
try {
  var t = localStorage.getItem('$themeStorageKey');
  if (t === 'light' || t === 'dark') document.documentElement.setAttribute('data-theme', t);
} catch (e) {}
''';

/// Додаткові глобальні стилі з Dart (основні стилі — у web/styles/).
List<StyleRule> get globalStyles => [];
