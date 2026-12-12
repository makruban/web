import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/mobile_menu.dart';
import '../components/nav_watcher.dart';
import '../components/theme_toggle.dart';
import '../constants/nav.dart';

/// Шапка: імʼя, 5 розділів, тема, кнопка запису.
/// На телефоні розділи ховаються в меню, а під іменем видно назву поточного розділу.
/// Перемикач UA / EN повернемо разом з англійською версією (див. TODO.md).
class SiteHeader extends StatelessComponent {
  const SiteHeader({super.key});

  @override
  Component build(BuildContext context) {
    return header(classes: 'br-nav', [
      div(classes: 'br-wrap br-nav__bar', [
        a(href: '/#top', classes: 'br-brand', [
          span(classes: 'br-brand__name', [.text('[Ім\'я Прізвище]')]),
          span(classes: 'br-label br-brand__sub', [.text('AI-інженер з впровадження')]),
          span(classes: 'br-label br-brand__where', attributes: {'aria-hidden': 'true'}, []),
        ]),
        nav(
          classes: 'br-navlinks',
          attributes: {'aria-label': 'Розділи сторінки'},
          [
            for (final s in navSections)
              a(href: s.href, classes: 'br-nav__link', attributes: {'data-nav': s.key}, [.text(s.short)]),
          ],
        ),
        div(classes: 'br-nav__tools', [
          span(classes: 'br-status br-status--open br-hide-md', [
            span(classes: 'br-status__dot', attributes: {'aria-hidden': 'true'}, []),
            .text('Беру [1] новий бізнес на [місяць]'),
          ]),
          div(classes: 'br-nav__theme', [const ThemeToggle()]),
          a(href: contactHref, classes: 'br-btn br-btn--primary br-hide-sm', [.text('Записатися на розмову')]),
          const MobileMenu(),
        ]),
      ]),
      const NavWatcher(),
    ]);
  }
}
