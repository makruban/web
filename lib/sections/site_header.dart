import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/theme_toggle.dart';

/// Шапка: імʼя, розділи, мова, тема, кнопка запису.
class SiteHeader extends StatelessComponent {
  const SiteHeader({super.key});

  @override
  Component build(BuildContext context) {
    return header(classes: 'br-nav', [
      div(
        classes: 'br-wrap',
        styles: Styles(
          raw: {
            'display': 'flex',
            'align-items': 'center',
            'justify-content': 'space-between',
            'gap': '16px',
            'min-height': '72px',
          },
        ),
        [
          a(
            href: '#top',
            styles: Styles(
              raw: {
                'display': 'flex',
                'flex-direction': 'column',
                'gap': '2px',
                'text-decoration': 'none',
                'color': 'var(--ink)',
              },
            ),
            [
              span(styles: Styles(raw: {'font-size': '17px', 'font-weight': '700', 'letter-spacing': '-0.01em'}), [
                .text('[Ім\'я Прізвище]'),
              ]),
              span(classes: 'br-label', styles: Styles(raw: {'font-size': '11px', 'line-height': '14px'}), [
                .text('AI-інженер з впровадження'),
              ]),
            ],
          ),
          nav(
            classes: 'br-navlinks',
            attributes: {'aria-label': 'Розділи сторінки'},
            [
              a(href: '#examples', classes: 'br-nav__link', [.text('Приклади')]),
              a(href: '#process', classes: 'br-nav__link', [.text('Як це працює')]),
              a(href: '#demo', classes: 'br-nav__link', [.text('Демо')]),
              a(href: '#about', classes: 'br-nav__link', [.text('Про мене')]),
              a(href: '#faq', classes: 'br-nav__link', [.text('Питання')]),
            ],
          ),
          div(styles: Styles(raw: {'display': 'flex', 'align-items': 'center', 'gap': '12px'}), [
            span(classes: 'br-status br-status--open br-hide-md', [
              span(classes: 'br-status__dot', attributes: {'aria-hidden': 'true'}, []),
              .text('Беру [1] новий бізнес на [місяць]'),
            ]),
            div(
              classes: 'br-lang',
              attributes: {'role': 'group', 'aria-label': 'Мова сторінки'},
              [
                a(href: '/', attributes: {'aria-current': 'page', 'lang': 'uk'}, [.text('UA')]),
                a(href: '#', attributes: {'aria-current': 'false', 'lang': 'en'}, [.text('EN')]),
              ],
            ),
            const ThemeToggle(),
            a(href: '#contact', classes: 'br-btn br-btn--primary br-hide-sm', [.text('Записатися на розмову')]),
          ]),
        ],
      ),
    ]);
  }
}
