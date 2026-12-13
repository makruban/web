import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/sleep_block.dart';

/// «Поки ви спали»: ліворуч заголовок і 4 плитки 2 × 2, праворуч телефон з нічною перепискою.
class SleepSection extends StatelessComponent {
  const SleepSection({super.key});

  static const _tiles = [
    ('msg', 'Відповідає клієнтам за секунди, цілодобово'),
    ('table', 'Записує замовлення у ваш облік'),
    ('hand', 'Складне передає вам або менеджеру'),
    ('sun', 'Зранку надсилає вам короткий звіт'),
  ];

  @override
  Component build(BuildContext context) {
    return section(id: 'sleep', classes: 'br-sec', [
      div(classes: 'br-wrap', [
        div(classes: 'sl-grid', [
          div(classes: 'sl-copy', [
            p(classes: 'br-label', [.text('Цілодобово')]),
            h2(classes: 'br-h2', [.text('Поки ви спали')]),
            p(classes: 'br-p', [
              .text(
                'Клієнти пишуть і ввечері, і вночі. Помічник відповідає одразу, записує замовлення, а складне лишає вам на ранок.',
              ),
            ]),
            ul(classes: 'sl-tiles', [
              for (final (icon, text) in _tiles)
                li(classes: 'sl-tile', [
                  span(classes: 'sl-tile__ic', [_icon(icon)]),
                  span([.text(text)]),
                ]),
            ]),
          ]),
          const SleepBlock(),
        ]),
      ]),
    ]);
  }

  static Component _icon(String key) => Component.element(
    tag: 'svg',
    attributes: {
      'viewBox': '0 0 24 24',
      'width': '20',
      'height': '20',
      'fill': 'none',
      'stroke': 'currentColor',
      'stroke-width': '1.7',
      'stroke-linecap': 'round',
      'stroke-linejoin': 'round',
      'aria-hidden': 'true',
      'focusable': 'false',
    },
    children: [RawText(_icons[key]!)],
  );

  static const _icons = {
    'msg': '<path d="M20.5 11.5a8 8 0 0 1-11.7 7.1L4 19.8l1.2-4.5A8 8 0 1 1 20.5 11.5Z"/>',
    'table': '<rect x="3.5" y="4.5" width="17" height="15" rx="2"/><path d="M3.5 9.5h17M3.5 14.5h17M9.5 4.5v15"/>',
    'hand': '<circle cx="9" cy="8" r="3.5"/><path d="M3 20c0-3.3 2.7-6 6-6M14 16h7m-3-3 3 3-3 3"/>',
    'sun':
        '<circle cx="12" cy="12" r="4"/><path d="M12 2.5v2M12 19.5v2M2.5 12h2M19.5 12h2M5.3 5.3l1.4 1.4M17.3 17.3l1.4 1.4M5.3 18.7l1.4-1.4M17.3 6.7l1.4-1.4"/>',
  };
}
