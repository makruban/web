import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/theme_toggle.dart';
import '../constants/fonts.dart';

/// Головна сторінка. Поки що — тимчасова сторінка перевірки дизайн-системи:
/// кольори, шрифти й компоненти br-. На кроці 3 її замінять блоки з полотна (Prosto.dc.html).
class Home extends StatelessComponent {
  const Home({super.key});

  static const _colors = [
    'bg', 'bg-alt', 'surface', 'surface-2', 'line', 'line-strong',
    'ink', 'ink-muted', 'accent', 'accent-ink', 'accent-soft', 'live',
  ];

  @override
  Component build(BuildContext context) {
    return main_(classes: 'br-container ds-check', [
      header(classes: 'ds-check__bar', [
        span(classes: 'br-status br-status--demo', [span(classes: 'br-status__dot', []), .text('перевірка дизайн-системи')]),
        const ThemeToggle(),
      ]),
      p(classes: 'br-label', [
        span(classes: 'br-label__index', [.text('01 / 03')]),
        span(classes: 'br-label__rule', []),
        .text('Шрифти: ${fontPair == FontPair.arsenalGeist ? 'Arsenal + Geist Mono' : 'Onest + JetBrains Mono'}'),
      ]),
      h1(classes: 'br-h1', [.text('Ґанок, єнот, їжак, пʼятниця: перевірка абетки')]),
      p([.text('Простий текст сторінки. Апостроф — пʼятниця, мʼята; знаки — ₴ 1 250, № 7.')]),
      p(classes: 'br-mono', [.text('Моно: 08:30 → 18:00 · 1 250 ₴ · № 42 · ґєії')]),

      p(classes: 'br-label', [span(classes: 'br-label__index', [.text('02 / 03')]), span(classes: 'br-label__rule', []), .text('Кольори')]),
      ul(classes: 'ds-check__swatches', [
        for (final c in _colors)
          li([
            span(classes: 'ds-check__chip', styles: Styles(raw: {'background': 'var(--$c)'}), []),
            code([.text('--$c')]),
          ]),
      ]),

      p(classes: 'br-label', [span(classes: 'br-label__index', [.text('03 / 03')]), span(classes: 'br-label__rule', []), .text('Компоненти')]),
      div(classes: 'ds-check__row', [
        a(classes: 'br-btn br-btn--primary', href: '#', [.text('Записатися на розмову'), span(classes: 'br-btn__arrow', [.text('→')])]),
        a(classes: 'br-btn', href: '#', [.text('Подивитися приклади')]),
        span(classes: 'br-status br-status--live', [span(classes: 'br-status__dot', []), .text('live')]),
        span(classes: 'br-status br-status--open', [span(classes: 'br-status__dot', []), .text('приймаю заявки')]),
        span(classes: 'br-chip', [.text('[Місто]')]),
      ]),
      figure(classes: 'br-fig', [
        span(classes: 'br-fig__label', [.text('Демо-сценарій')]),
        span(classes: 'br-fig__value', [.text('[N] год')]),
        p(classes: 'br-fig__text', [.text('на тиждень повертається власнику')]),
      ]),
      div(classes: 'br-faq', [
        details(classes: 'br-faq__item', [
          summary(classes: 'br-faq__q', [.text('Скільки це коштує?')]),
          div(classes: 'br-faq__a', [p([.text('[ціна]')])]),
        ]),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.ds-check').styles(padding: Padding.symmetric(vertical: 48.px)),
    css('.ds-check > * + *').styles(margin: Margin.only(top: 24.px)),
    css('.ds-check__bar').styles(display: .flex, justifyContent: .spaceBetween, alignItems: .center, gap: Gap.all(12.px)),
    css('.ds-check__row').styles(display: .flex, flexWrap: .wrap, alignItems: .center, gap: Gap.all(12.px)),
    css('.ds-check__swatches').styles(
      display: .grid,
      padding: .zero,
      raw: {'list-style': 'none', 'grid-template-columns': 'repeat(auto-fill, minmax(150px, 1fr))', 'gap': '12px'},
    ),
    css('.ds-check__swatches li').styles(display: .flex, alignItems: .center, gap: Gap.all(8.px), raw: {'font-family': 'var(--font-mono)', 'font-size': '12px', 'color': 'var(--ink-muted)'}),
    css('.ds-check__chip').styles(width: 32.px, height: 32.px, raw: {'border-radius': 'var(--radius-sm)', 'border': '1px solid var(--line)'}),
  ];
}
