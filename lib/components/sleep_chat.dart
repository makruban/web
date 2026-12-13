import 'dart:async';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:universal_web/js_interop.dart';
import 'package:universal_web/web.dart' as web;

import '../constants/motion.dart';

/// Що сталося «за лаштунками» після відповіді помічника.
class _Tag {
  const _Tag(this.text, {this.handoff = false});
  final String text;

  /// true — справу передано людині (помаранчева плашка), false — зроблено самим помічником (зелена).
  final bool handoff;
}

/// Одна пара «клієнт → помічник».
class _Pair {
  const _Pair(this.time, this.question, this.answer, [this.tags = const []]);
  final String time;
  final String question;
  final String answer;
  final List<_Tag> tags;
}

/// Сценарій — демо, не реальні дані. Бізнес навмисно не названо: так пише будь-який.
const _pairs = [
  _Pair('22:14', 'Ви завтра працюєте з восьмої?', 'Так, з 8:00 до 20:00. Чекаємо!'),
  _Pair('23:02', 'Можна замовити на суботу, на 12:00?', 'Так, записав: субота, 12:00. У п\'ятницю нагадаю.', [
    _Tag('Замовлення записано в облік'),
    _Tag('Нагадування на п\'ятницю заплановано'),
  ]),
  _Pair('01:47', 'А можна змінити адресу доставки?', 'Передав менеджеру. Зранку вам підтвердять нову адресу.', [
    _Tag('Передано менеджеру на ранок', handoff: true),
  ]),
];

/// Ритм сценарію, секунди: кожна пара — повідомлення клієнта, «друкує…», відповідь, плашки.
const _start = 0.4;
const _step = 2.6;

/// «Поки ви спали»: нічна переписка AI-помічника з клієнтами в рамці телефона.
/// Повідомлення з'являються по одному, під відповідями — плашки «що сталося».
///
/// Уся анімація — у web/styles/sleep.css (лише transform і opacity, затримки через --d).
/// Тут тільки класи стану:
/// - `is-armed` — початковий кадр (без JS і при зменшенні руху його немає, видно кінцевий кадр);
/// - `is-play` — запуск, коли на екрані 40% блоку;
/// - `is-off` — блок поза екраном, анімації на паузі.
///
/// Тут немає `@client`, щоб блок можна було вкласти в інший клієнтський компонент
/// (вкладені `@client` Jaspr не дозволяє). У статичній частині сторінки його
/// загортає SleepBlock (lib/components/sleep_block.dart).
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

  /// «Програти ще раз»: знімаємо is-play і за кадр ставимо знову — CSS-анімації стартують спочатку.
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
    'sl',
    if (armed) 'is-armed',
    if (play) 'is-play',
    if (off) 'is-off',
  ].join(' ');

  static Styles _d(double s) => Styles(raw: {'--d': '${s.toStringAsFixed(2)}s'});

  @override
  Component build(BuildContext context) {
    final rows = <Component>[];
    for (var k = 0; k < _pairs.length; k++) {
      final pair = _pairs[k];
      final b = _start + k * _step;
      rows.add(
        li(classes: 'sl-row sl-row--in sl-anim', styles: _d(b), [
          p(classes: 'mk-bub mk-bub--out', [
            span(classes: 'br-sr', [.text('Клієнт, ${pair.time}: ')]),
            .text(pair.question),
            span(classes: 'mk-time', attributes: {'aria-hidden': 'true'}, [.text(pair.time)]),
          ]),
        ]),
      );
      rows.add(
        li(classes: 'sl-row sl-row--ai', [
          span(
            classes: 'mk-typing sl-typing',
            styles: _d(b + .5),
            attributes: {'aria-hidden': 'true'},
            [
              i([]),
              i([]),
              i([]),
            ],
          ),
          p(classes: 'mk-bub mk-bub--ai sl-anim', styles: _d(b + 1.35), [
            span(classes: 'br-sr', [.text('AI-помічник: ')]),
            .text(pair.answer),
            span(classes: 'mk-time', attributes: {'aria-hidden': 'true'}, [.text(pair.time)]),
          ]),
        ]),
      );
      for (var t = 0; t < pair.tags.length; t++) {
        final tag = pair.tags[t];
        rows.add(
          li(classes: 'sl-tag${tag.handoff ? ' sl-tag--hand' : ''} sl-anim', styles: _d(b + 1.8 + t * .3), [
            span(classes: 'sl-tag__ic', attributes: {'aria-hidden': 'true'}, [.text(tag.handoff ? '→' : '✓')]),
            .text(tag.text),
          ]),
        );
      }
    }

    return figure(id: component.id, classes: _classes, [
      div(classes: 'sl-stage', [
        div(classes: 'mk-phone sl-phone', [
          div(classes: 'mk-phone__screen', [
            div(classes: 'mk-status', [
              span(classes: 'mk-status__time', [.text('01:48')]),
              span(classes: 'mk-status__ic', attributes: {'aria-hidden': 'true'}, [i([]), i([]), i([])]),
            ]),
            div(classes: 'mk-chead', [
              span(classes: 'mk-chead__ava', attributes: {'aria-hidden': 'true'}, [.text('AI')]),
              div(classes: 'mk-chead__who', [
                span(classes: 'mk-chead__name', [.text('Помічник вашого бізнесу')]),
                span(classes: 'mk-chead__meta', [.text('онлайн, навіть уночі')]),
              ]),
            ]),
            ol(
              classes: 'sl-log',
              attributes: {'aria-label': 'Переписка вночі'},
              [
                ...rows,
              ],
            ),
            div(
              classes: 'mk-input',
              attributes: {'aria-hidden': 'true'},
              [
                span(classes: 'mk-input__ph', [.text('Повідомлення')]),
                span(classes: 'mk-input__send', [.text('↑')]),
              ],
            ),
          ]),
        ]),
      ]),
      figcaption(classes: 'sl-foot', [
        span(classes: 'sl-demo', [.text('Демо-сценарій')]),
        Component.element(
          tag: 'button',
          classes: 'sl-replay',
          attributes: {'type': 'button', 'data-track': 'sleep-replay'},
          events: {'click': replay},
          children: [.text('Програти ще раз')],
        ),
      ]),
    ]);
  }
}
