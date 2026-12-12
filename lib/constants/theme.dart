import 'package:jaspr/dom.dart';

/// Глобальні стилі. Кольори, шрифти й компоненти дизайн-системи byruban
/// (tokens.json, bundle.css) додаються на кроці 2.
List<StyleRule> get globalStyles => [
  css('html, body').styles(
    padding: .zero,
    margin: .zero,
    fontFamily: FontFamilies.sansSerif,
  ),
];
