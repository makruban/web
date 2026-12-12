import 'dart:async';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:universal_web/js_interop.dart';
import 'package:universal_web/web.dart' as web;

import '../constants/motion.dart';

/// Одна справа зі шкали дня (демо-сценарій).
class _Task {
  const _Task(this.time, this.name, this.minutes, this.freed);

  final String time;
  final String name;

  /// Скільки хвилин справа забирає у власника зараз.
  final int minutes;

  /// Скільки хвилин звільняє AI-помічник (решта — на перевірку).
  final int freed;
}

const _tasks = [
  _Task('08:00', 'Звіт за вчора', 45, 40),
  _Task('09:30', 'Залишки й замовлення постачальникам', 45, 40),
  _Task('11:30', 'Відповіді в Instagram і Telegram', 30, 25),
  _Task('13:00', 'Графік змін на тиждень', 30, 25),
  _Task('15:00', 'Передрук замовлень у таблицю', 45, 40),
  _Task('17:00', 'Однакові питання клієнтів', 30, 25),
  _Task('20:30', 'Директ після закриття', 60, 60),
];

/// Разом рутини: 4 год 45 хв. Звільняється 4 год 15 хв, лишається 30 хв.
final int _total = _tasks.fold(0, (sum, t) => sum + t.minutes);

/// Таймінг збігається з web/styles/day.css (--day-lead, --day-step).
const _leadMs = 400;
const _stepMs = 350;
final int _runMs = _leadMs + _stepMs * _tasks.length;

/// «4 год 45 хв», «30 хв».
String fmtDuration(int m) {
  final h = m ~/ 60;
  final mm = m % 60;
  if (h == 0) return '$mm хв';
  return '$h год ${mm.toString().padLeft(2, '0')} хв';
}

/// «Ваш день»: лічильник рутини й шкала дня. Коли 40% блоку на екрані, справи
/// по одній переходять до AI-помічника (до 4 с, один раз). Повтор — кнопкою.
/// Якщо ввімкнено зменшення руху, одразу показує кінцевий стан.
@client
class DayDemo extends StatefulComponent {
  const DayDemo({super.key});

  @override
  State<DayDemo> createState() => _DayDemoState();
}

class _DayDemoState extends State<DayDemo> {
  /// before → run → done.
  String dayState = 'before';
  int freed = 0;
  web.IntersectionObserver? _observer;
  Timer? _tick;
  Timer? _delay;
  DateTime? _start;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) Future(_observe);
  }

  void _observe() {
    final el = web.document.querySelector('.br-day');
    if (el == null) return;
    _observer = web.IntersectionObserver(
      ((JSArray<web.IntersectionObserverEntry> entries, web.IntersectionObserver obs) {
        if (!entries.toDart.any((e) => e.isIntersecting)) return;
        obs.disconnect();
        if (dayState == 'before') _run();
      }).toJS,
      web.IntersectionObserverInit(threshold: 0.4.toJS),
    );
    _observer!.observe(el);
  }

  /// Скільки хвилин звільнено на мить t (мс від старту): кожна справа
  /// звільняє свої хвилини рівномірно впродовж свого кроку.
  int _freedAt(int t) {
    var sum = 0.0;
    for (var i = 0; i < _tasks.length; i++) {
      final p = ((t - _leadMs - i * _stepMs) / _stepMs).clamp(0.0, 1.0);
      sum += _tasks[i].freed * p;
    }
    return sum.round();
  }

  void _stop() {
    _tick?.cancel();
    _delay?.cancel();
    _tick = null;
    _delay = null;
  }

  void _finish() {
    _stop();
    setState(() {
      dayState = 'done';
      freed = _freedAt(_runMs);
    });
  }

  void _run() {
    _stop();
    if (reducedMotion()) {
      _finish();
      return;
    }
    _start = DateTime.now();
    setState(() {
      dayState = 'run';
      freed = 0;
    });
    _tick = Timer.periodic(const Duration(milliseconds: 40), (_) {
      if (!mounted) return _stop();
      final t = DateTime.now().difference(_start!).inMilliseconds;
      if (t >= _runMs) return _finish();
      final f = _freedAt(t);
      if (f != freed) setState(() => freed = f);
    });
  }

  void _reset() {
    _stop();
    setState(() {
      dayState = 'before';
      freed = 0;
    });
  }

  void showBefore(web.Event _) => _reset();

  void showAfter(web.Event _) {
    if (dayState == 'before') _run();
  }

  void replay(web.Event _) {
    _reset();
    if (reducedMotion()) return _finish();
    _delay = Timer(const Duration(milliseconds: 300), () {
      if (mounted) _run();
    });
  }

  @override
  void dispose() {
    _stop();
    _observer?.disconnect();
    super.dispose();
  }

  Component _button(String label, bool pressed, void Function(web.Event) onClick) {
    return Component.element(
      tag: 'button',
      attributes: {'type': 'button', 'aria-pressed': '$pressed'},
      events: {'click': onClick},
      children: [.text(label)],
    );
  }

  @override
  Component build(BuildContext context) {
    final saved = _freedAt(_runMs);
    final left = _total - freed;
    final before = dayState == 'before';

    return div(classes: 'br-day', attributes: {'data-state': dayState}, [
      div(classes: 'br-day__head', [
        span(classes: 'br-status br-status--demo br-day__tag', [
          span(classes: 'br-status__dot', attributes: {'aria-hidden': 'true'}, []),
          .text('демо-сценарій · типовий день власника'),
        ]),
        div(classes: 'br-day__meter', attributes: {'aria-hidden': 'true'}, [
          p(classes: 'br-day__mlabel', [
            span(classes: 'br-day__before', [.text('Рутина')]),
            span(classes: 'br-day__after', [.text('Вам лишається')]),
          ]),
          p(classes: 'br-day__num', [.text(fmtDuration(left))]),
          p(classes: 'br-day__msub', [
            span(classes: 'br-day__before', [.text('звільнено +${fmtDuration(freed)}')]),
            span(classes: 'br-day__after', [
              .text('на перевірку · '),
              span(classes: 'br-day__was', [.text('було ${fmtDuration(_total)}')]),
            ]),
          ]),
        ]),
      ]),
      p(classes: 'br-day__sr', [
        .text(
          'Демо-сценарій: рутина забирає у власника ${fmtDuration(_total)} щодня. '
          'AI-помічник бере її на себе, власнику лишається ${fmtDuration(_total - saved)} на перевірку, '
          'тобто +${fmtDuration(saved)} щодня.',
        ),
      ]),
      div(classes: 'br-day__lanes', attributes: {'aria-hidden': 'true'}, [
        span([]),
        span([.text('Ви')]),
        span([.text('AI-помічник')]),
      ]),
      ol(classes: 'br-day__list', [
        for (var i = 0; i < _tasks.length; i++)
          li(classes: 'br-day__row', styles: Styles(raw: {'--i': '$i'}), [
            span(classes: 'br-day__time', [
              .text(_tasks[i].time),
              span(classes: 'br-day__fill', attributes: {'aria-hidden': 'true'}, []),
            ]),
            div(classes: 'br-day__track', [
              span(classes: 'br-day__ghost', attributes: {'aria-hidden': 'true'}, [
                .text('вільно · ${fmtDuration(_tasks[i].minutes).replaceAll(' 00 хв', '')}'),
              ]),
              div(classes: 'br-day__task', [
                span(classes: 'br-day__name', [.text(_tasks[i].name)]),
                span(classes: 'br-day__dur', [.text(fmtDuration(_tasks[i].minutes).replaceAll(' 00 хв', ''))]),
                span(classes: 'br-day__who', attributes: {'aria-hidden': 'true'}, [
                  span(classes: 'br-day__you', [.text('Ви')]),
                  span(classes: 'br-day__ai', [.text('AI')]),
                ]),
              ]),
            ]),
          ]),
      ]),
      div(classes: 'br-day__sum', attributes: {'aria-hidden': 'true'}, [
        p(classes: 'br-day__before', [
          .text('Рутина забирає у вас '),
          span(classes: 'br-day__big', [.text(fmtDuration(_total))]),
          .text(' щодня.'),
        ]),
        p(classes: 'br-day__after', [
          span(classes: 'br-day__big', [.text('+${fmtDuration(saved)} щодня')]),
          .text('— на клієнтів, команду чи вихідний'),
        ]),
      ]),
      div(classes: 'br-day__ctrl', [
        div(classes: 'br-seg', attributes: {'role': 'group', 'aria-label': 'Показати день'}, [
          _button('Зараз', before, showBefore),
          _button('З AI', !before, showAfter),
        ]),
        Component.element(
          tag: 'button',
          classes: 'br-btn br-btn--ghost br-day__replay',
          attributes: {'type': 'button'},
          events: {'click': replay},
          children: [
            svg(
              attributes: {'viewBox': '0 0 24 24', 'aria-hidden': 'true', 'focusable': 'false'},
              [
                path(d: 'M3 12a9 9 0 1 0 3-6.7', []),
                path(d: 'M3 4v5h5', []),
              ],
            ),
            .text('Повторити'),
          ],
        ),
      ]),
    ]);
  }
}
