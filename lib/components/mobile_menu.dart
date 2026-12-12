import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:universal_web/js_interop.dart';
import 'package:universal_web/web.dart' as web;

import '../constants/contacts.dart';
import '../constants/nav.dart';
import 'nav_icons.dart';
import 'theme_toggle.dart';

/// Мобільне меню (екрани до 1060 px): кнопка «Меню» в шапці відкриває список розділів
/// на весь екран. Закривається кнопкою «Закрити», клавішею Esc, свайпом праворуч
/// або вибором розділу. Поки меню відкрите, фокус лишається всередині.
@client
class MobileMenu extends StatefulComponent {
  const MobileMenu({super.key});

  @override
  State<MobileMenu> createState() => _MobileMenuState();
}

class _MobileMenuState extends State<MobileMenu> {
  bool open = false;
  String? current;
  JSFunction? _onKey;
  double? _touchX;
  double? _touchY;

  void _open(web.Event _) {
    if (open) return;
    setState(() {
      open = true;
      current = web.document.documentElement?.getAttribute('data-section');
    });
    web.document.documentElement?.setAttribute('data-menu', 'open');
    _onKey = ((web.KeyboardEvent e) => _key(e)).toJS;
    web.document.addEventListener('keydown', _onKey);
    Future(() => (web.document.querySelector('#br-menu .br-menu__close') as web.HTMLElement?)?.focus());
  }

  void _close({bool returnFocus = true}) {
    if (!open) return;
    setState(() => open = false);
    web.document.documentElement?.removeAttribute('data-menu');
    if (_onKey != null) web.document.removeEventListener('keydown', _onKey);
    _onKey = null;
    if (returnFocus) {
      Future(() => (web.document.querySelector('.br-menubtn') as web.HTMLElement?)?.focus());
    }
  }

  void _key(web.KeyboardEvent e) {
    if (e.key == 'Escape') {
      e.preventDefault();
      _close();
      return;
    }
    if (e.key != 'Tab') return;
    // Фокус ходить по колу всередині меню.
    final items = web.document.querySelectorAll('#br-menu a[href], #br-menu button');
    if (items.length == 0) return;
    final first = items.item(0) as web.HTMLElement;
    final last = items.item(items.length - 1) as web.HTMLElement;
    final active = web.document.activeElement;
    if (e.shiftKey && (active == first || active == null)) {
      e.preventDefault();
      last.focus();
    } else if (!e.shiftKey && active == last) {
      e.preventDefault();
      first.focus();
    }
  }

  void _touchStart(web.Event e) {
    final t = (e as web.TouchEvent).touches.item(0);
    _touchX = t?.clientX.toDouble();
    _touchY = t?.clientY.toDouble();
  }

  void _touchEnd(web.Event e) {
    final t = (e as web.TouchEvent).changedTouches.item(0);
    if (t == null || _touchX == null || _touchY == null) return;
    final dx = t.clientX - _touchX!;
    final dy = (t.clientY - _touchY!).abs();
    _touchX = null;
    if (dx > 80 && dy < 60) _close(returnFocus: false);
  }

  @override
  Component build(BuildContext context) {
    return .fragment([
      button(
        classes: 'br-menubtn',
        attributes: {
          'type': 'button',
          'aria-expanded': '$open',
          'aria-controls': 'br-menu',
        },
        events: {'click': _open},
        [navIcon('menu'), span([.text('Меню')])],
      ),
      if (open)
        div(
          id: 'br-menu',
          classes: 'br-menu',
          attributes: {'role': 'dialog', 'aria-modal': 'true', 'aria-label': 'Меню'},
          events: {'touchstart': _touchStart, 'touchend': _touchEnd},
          [
            div(classes: 'br-menu__top', [
              span(classes: 'br-label', [.text('Розділи')]),
              button(
                classes: 'br-iconbtn br-menu__close',
                attributes: {'type': 'button', 'aria-label': 'Закрити меню'},
                events: {'click': (_) => _close()},
                [navIcon('close')],
              ),
            ]),
            nav(attributes: {'aria-label': 'Розділи сторінки'}, [
              ol(classes: 'br-menu__list', [
                for (final (i, s) in navSections.indexed)
                  li([
                    a(
                      href: s.href,
                      classes: 'br-menu__link',
                      attributes: {
                        'data-nav': s.key,
                        if (current == s.key) 'aria-current': 'true',
                      },
                      events: {'click': (_) => _close(returnFocus: false)},
                      [
                        span(classes: 'br-menu__n', attributes: {'aria-hidden': 'true'}, [
                          .text('0${i + 1}'),
                        ]),
                        span(classes: 'br-menu__text', [
                          span(classes: 'br-menu__label', [.text(s.label)]),
                          span(classes: 'br-menu__hint', [.text(s.hint)]),
                        ]),
                      ],
                    ),
                  ]),
              ]),
            ]),
            div(classes: 'br-menu__bottom', [
              a(
                href: contactHref,
                classes: 'br-btn br-btn--primary br-menu__cta',
                events: {'click': (_) => _close(returnFocus: false)},
                [
                  .text('Записатися на розмову '),
                  span(classes: 'br-btn__arrow', attributes: {'aria-hidden': 'true'}, [.text('→')]),
                ],
              ),
              div(classes: 'br-menu__row', [
                a(href: telegramHref, classes: 'br-btn', [.text('Telegram')]),
                a(href: viberHref, classes: 'br-btn', [.text('Viber')]),
                a(href: whatsappHref, classes: 'br-btn', [.text('WhatsApp')]),
              ]),
              div(classes: 'br-menu__row br-menu__row--theme', [
                span(classes: 'br-small', [.text('Тема')]),
                const ThemeToggle(),
              ]),
            ]),
          ],
        ),
    ]);
  }
}
