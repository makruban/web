import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/nav_icons.dart';
import '../constants/contacts.dart';
import '../constants/nav.dart';

/// Підвал: друга навігація для тих, хто догорнув до кінця.
/// Розділи, контакти, політика конфіденційності й «Нагору».
class SiteFooter extends StatelessComponent {
  const SiteFooter({super.key});

  @override
  Component build(BuildContext context) {
    return footer(classes: 'br-foot', [
      div(classes: 'br-wrap', [
        div(classes: 'br-foot__grid', [
          div(classes: 'br-foot__about', [
            p(classes: 'br-foot__name', [.text('[Ім\'я Прізвище]')]),
            p(classes: 'br-small', [
              .text('AI, який бере рутину вашого бізнесу на себе.'),
            ]),
            a(href: contactHref, classes: 'br-btn br-btn--primary br-foot__cta', [
              .text('Записатися на розмову '),
              span(classes: 'br-btn__arrow', attributes: {'aria-hidden': 'true'}, [.text('→')]),
            ]),
          ]),
          nav(classes: 'br-foot__col', attributes: {'aria-label': 'Розділи сторінки в підвалі'}, [
            p(classes: 'br-label', [.text('Розділи')]),
            ul(classes: 'br-foot__list', [
              for (final s in navSections)
                li([a(href: s.href, classes: 'br-nav__link', [.text(s.label)])]),
            ]),
          ]),
          div(classes: 'br-foot__col', [
            p(classes: 'br-label', [.text('Звʼязок')]),
            ul(classes: 'br-foot__list', [
              li([a(href: telegramHref, classes: 'br-nav__link', [.text('Telegram')])]),
              li([a(href: viberHref, classes: 'br-nav__link', [.text('Viber')])]),
              li([a(href: whatsappHref, classes: 'br-nav__link', [.text('WhatsApp')])]),
              li([span(classes: 'br-foot__plain', [.text(emailText)])]),
              li([span(classes: 'br-foot__plain', [.text(phoneText)])]),
            ]),
          ]),
        ]),
        div(classes: 'br-foot__bottom', [
          span(classes: 'br-mono', [.text('© 2026 [Ім\'я Прізвище] · byruban.com')]),
          div(classes: 'br-foot__links', [
            a(href: privacyHref, classes: 'br-nav__link', [.text('Політика конфіденційності')]),
            a(href: '/#top', classes: 'br-nav__link br-foot__up', [
              navIcon('up', size: 16),
              .text(' Нагору'),
            ]),
          ]),
        ]),
      ]),
    ]);
  }
}
