import 'dart:async';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:universal_web/js_interop.dart';
import 'package:universal_web/web.dart' as web;

import '../constants/motion.dart';

/// Одна пара повідомлень у сценарії «Поки ви спали».
class _Pair {
  const _Pair(this.meta, this.question, this.answer);
  final String meta;
  final String question;
  final String answer;
}

/// Сценарій — демо, не реальні дані.
const _pairs = [
  _Pair('22:14 · Instagram', 'Ви завтра працюєте з восьмої?', 'Так, з 8:00 до 21:00. Чекаємо на вас!'),
  _Pair('23:02 · Telegram', 'Можна замовити торт на суботу?', 'Так! Записав передзамовлення: «Наполеон», субота, 12:00.'),
  _Pair('01:47 · Instagram', 'У вас є безлактозне молоко?', 'Є безлактозне й вівсяне — для будь-якого напою.'),
  _Pair('06:55 · Відгук у Google', '2 зірки: «Довго чекав на каву».', 'Передав власнику: потрібна ваша відповідь.'),
];

/// «Поки ви спали»: чат AI-помічника кавʼярні, який уночі відповідає клієнтам,
/// а о 07:30 надсилає ранковий підсумок. Самостійний блок — можна ставити будь-де.
///
/// Уся анімація — у web/styles/sleep.css (лише transform і opacity, затримки CSS).
/// Тут тільки класи стану:
/// - `is-armed` — початковий кадр (без JS і при зменшенні руху його немає, видно кінцевий кадр);
/// - `is-play` — запуск, коли на екрані 40% блоку;
/// - `is-off` — блок поза екраном, анімації на паузі.
///
/// Тут немає `@client`, бо блок стоїть усередині клієнтського компонента ExamplesTabs,
/// а вкладені `@client` Jaspr не дозволяє. Щоб поставити його в статичну частину сторінки,
/// загорніть у власний маленький `@client`-компонент.
class SleepChat extends StatefulComponent {
  const SleepChat({this.id = 'sleep-chat', super.key});

  /// id кореневого елемента (потрібен, щоб стежити за видимістю блоку).
  final String id;

  @override
  State<SleepChat> createState() => _SleepChatState();
}

class _SleepChatState extends State<SleepChat> {
  bool armed = false;
  bool play = false;
  bool off = false;
  web.IntersectionObserver? _observer;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) Future(_observe);
  }

  void _observe() {
    if (reducedMotion()) return;
    final el = web.document.getElementById(component.id);
    if (el == null) return;
    setState(() => armed = true);
    _observer = web.IntersectionObserver(
      ((JSArray<web.IntersectionObserverEntry> entries, web.IntersectionObserver _) {
        for (final e in entries.toDart) {
          final start = !play && e.intersectionRatio >= 0.4;
          final isOff = !e.isIntersecting;
          if (start || isOff != off) {
            setState(() {
              if (start) play = true;
              off = isOff;
            });
          }
        }
      }).toJS,
      web.IntersectionObserverInit(threshold: [0.0.toJS, 0.4.toJS].toJS),
    );
    _observer!.observe(el);
  }

  /// «Повторити»: знімаємо is-play і за кадр ставимо знову — CSS-анімації стартують спочатку.
  void replay(web.Event _) {
    _timer?.cancel();
    setState(() {
      armed = true;
      play = false;
    });
    _timer = Timer(const Duration(milliseconds: 40), () {
      if (mounted) setState(() => play = true);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _observer?.disconnect();
    super.dispose();
  }

  String get _classes => [
    'br-sleep',
    if (armed) 'is-armed',
    if (play) 'is-play',
    if (off) 'is-off',
  ].join(' ');

  @override
  Component build(BuildContext context) {
    return figure(id: component.id, classes: _classes, [
      figcaption(classes: 'br-sleep__head', [
        span(
          classes: 'br-sleep__sky',
          attributes: {'aria-hidden': 'true'},
          [_moon(), _sun()],
        ),
        span(classes: 'br-sleep__who-is', [
          span(classes: 'br-sleep__name', [.text('AI-помічник кавʼярні «[Назва]»')]),
          span(classes: 'br-sleep__demo', [.text('демо-сценарій')]),
        ]),
        // Годинник малює CSS (лічильники); для екранних читачів він прихований.
        span(classes: 'br-sleep__clock', attributes: {'aria-hidden': 'true'}, []),
      ]),
      p(classes: 'br-sr', [
        .text('Поки ви спали, з 22:00 до 07:30, AI-помічник відповідав клієнтам. Ось переписка.'),
      ]),
      ol(classes: 'br-sleep__log', [
        for (var k = 0; k < _pairs.length; k++) _pair(k, _pairs[k]),
      ]),
      div(classes: 'br-sleep__sum', [
        p(classes: 'br-sleep__sumk', [.text('07:30 · Ранковий підсумок')]),
        p(classes: 'br-sleep__sumt', [
          .text('Поки ви спали: '),
          span(classes: 'br-sleep__facts', [
            span([.text('14 питань')]),
            .text(' · '),
            span([.text('3 передзамовлення')]),
            .text(' · '),
            span([.text('1 відгук чекає на вас')]),
          ]),
        ]),
        a(href: '#process', classes: 'br-sleep__go', [
          .text('Як це працює '),
          span(attributes: {'aria-hidden': 'true'}, [.text('→')]),
        ]),
      ]),
      div(classes: 'br-sleep__foot', [
        Component.element(
          tag: 'button',
          classes: 'br-sleep__replay',
          attributes: {'type': 'button'},
          events: {'click': replay},
          children: [.text('Повторити')],
        ),
      ]),
    ]);
  }

  Component _pair(int index, _Pair pair) {
    return li(classes: 'br-sleep__pair', styles: Styles(raw: {'--i': '$index'}), [
      div(classes: 'br-sleep__cl', [
        span(classes: 'br-sleep__meta', [.text(pair.meta)]),
        p(classes: 'br-sleep__msg br-sleep__msg--in', [
          span(classes: 'br-sr', [.text('Клієнт: ')]),
          .text(pair.question),
        ]),
      ]),
      div(classes: 'br-sleep__slot', [
        span(
          classes: 'br-sleep__typing',
          attributes: {'aria-hidden': 'true'},
          [
            for (var n = 0; n < 3; n++) i(styles: Styles(raw: {'--n': '$n'}), []),
          ],
        ),
        div(classes: 'br-sleep__ai', [
          p(classes: 'br-sleep__msg br-sleep__msg--ai', [
            span(classes: 'br-sr', [.text('AI-помічник: ')]),
            .text(pair.answer),
          ]),
          span(classes: 'br-sleep__by', attributes: {'aria-hidden': 'true'}, [.text('AI')]),
        ]),
      ]),
    ]);
  }

  Component _moon() => Component.element(
    tag: 'svg',
    classes: 'br-sleep__moon',
    attributes: {
      'width': '20',
      'height': '20',
      'viewBox': '0 0 24 24',
      'fill': 'none',
      'stroke': 'currentColor',
      'stroke-width': '1.7',
      'stroke-linecap': 'round',
      'stroke-linejoin': 'round',
    },
    children: [
      Component.element(tag: 'path', attributes: {'d': 'M20 14.5A8.5 8.5 0 0 1 9.5 4a8.5 8.5 0 1 0 10.5 10.5z'}),
    ],
  );

  Component _sun() => Component.element(
    tag: 'svg',
    classes: 'br-sleep__sun',
    attributes: {
      'width': '20',
      'height': '20',
      'viewBox': '0 0 24 24',
      'fill': 'none',
      'stroke': 'currentColor',
      'stroke-width': '1.7',
      'stroke-linecap': 'round',
    },
    children: [
      Component.element(tag: 'circle', attributes: {'cx': '12', 'cy': '12', 'r': '4.5'}),
      Component.element(
        tag: 'path',
        attributes: {
          'd': 'M12 2.5v2M12 19.5v2M2.5 12h2M19.5 12h2M5.3 5.3l1.4 1.4M17.3 17.3l1.4 1.4M5.3 18.7l1.4-1.4M17.3 6.7l1.4-1.4',
        },
      ),
    ],
  );
}
