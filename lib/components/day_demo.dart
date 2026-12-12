import 'dart:async';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:universal_web/js_interop.dart';
import 'package:universal_web/web.dart' as web;

import '../constants/motion.dart';

/// «Ваш день»: перемикач «Зараз / З AI-помічником» і стрічка дня власника.
/// Коли блок уперше потрапляє на екран, сам перемикається на «З AI-помічником»
/// (якщо відвідувач ще не натискав перемикач і не ввімкнув зменшення руху).
@client
class DayDemo extends StatefulComponent {
  const DayDemo({super.key});

  @override
  State<DayDemo> createState() => _DayDemoState();
}

class _DayDemoState extends State<DayDemo> {
  String dayMode = 'before';
  bool touched = false;
  web.IntersectionObserver? _observer;
  Timer? _timer;

  bool get dayBefore => dayMode == 'before';
  bool get dayAfter => dayMode == 'after';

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
        if (reducedMotion() || touched) return;
        _timer = Timer(const Duration(milliseconds: 1400), () {
          if (!touched && mounted) setState(() => dayMode = 'after');
        });
      }).toJS,
      web.IntersectionObserverInit(threshold: 0.35.toJS),
    );
    _observer!.observe(el);
  }

  void setDay(String d) {
    _timer?.cancel();
    setState(() {
      dayMode = d;
      touched = true;
    });
  }

  void setDayBefore(web.Event _) => setDay('before');
  void setDayAfter(web.Event _) => setDay('after');

  @override
  void dispose() {
    _timer?.cancel();
    _observer?.disconnect();
    super.dispose();
  }

  @override
  Component build(BuildContext context) {
    return .fragment([
      div(classes: 'br-dayTop', [
        div(
          classes: 'br-seg',
          attributes: {'role': 'group', 'aria-label': 'Показати день'},
          [
            Component.element(
              tag: 'button',
              attributes: {'type': 'button', 'aria-pressed': '$dayBefore'},
              events: {'click': setDayBefore},
              children: [.text('Зараз')],
            ),
            Component.element(
              tag: 'button',
              attributes: {'type': 'button', 'aria-pressed': '$dayAfter'},
              events: {'click': setDayAfter},
              children: [.text('З AI-помічником')],
            ),
          ],
        ),
        span(classes: 'br-status br-status--demo', [
          span(classes: 'br-status__dot', attributes: {'aria-hidden': 'true'}, []),
          .text('демо-сценарій · типовий день власника'),
        ]),
      ]),
      div(
        classes: 'br-day',
        attributes: {'data-day': '$dayMode'},
        [
          div(
            classes: 'br-day__row',
            attributes: {'aria-hidden': 'true'},
            [
              span([]),
              div(classes: 'br-day__lanes', [
                span([.text('Ви')]),
                span([.text('AI-помічник')]),
              ]),
            ],
          ),
          div(classes: 'br-day__row', [
            span(classes: 'br-day__time', [.text('08:00')]),
            div(classes: 'br-day__track', [
              span(classes: 'br-day__ghost', [.text('вільно · 45 хв')]),
              span(classes: 'br-day__task', [
                span([.text('Звіт за вчора')]),
                span(classes: 'br-day__dur', [.text('45 хв')]),
              ]),
            ]),
          ]),
          div(classes: 'br-day__row', [
            span(classes: 'br-day__time', [.text('09:30')]),
            div(classes: 'br-day__track', [
              span(classes: 'br-day__ghost', [.text('вільно · 45 хв')]),
              span(classes: 'br-day__task', [
                span([.text('Залишки й замовлення постачальникам')]),
                span(classes: 'br-day__dur', [.text('45 хв')]),
              ]),
            ]),
          ]),
          div(classes: 'br-day__row', [
            span(classes: 'br-day__time', [.text('11:30')]),
            div(classes: 'br-day__track', [
              span(classes: 'br-day__ghost', [.text('вільно · 30 хв')]),
              span(classes: 'br-day__task', [
                span([.text('Відповіді в Instagram і Telegram')]),
                span(classes: 'br-day__dur', [.text('30 хв')]),
              ]),
            ]),
          ]),
          div(classes: 'br-day__row', [
            span(classes: 'br-day__time', [.text('13:00')]),
            div(classes: 'br-day__track', [
              span(classes: 'br-day__ghost', [.text('вільно · 30 хв')]),
              span(classes: 'br-day__task', [
                span([.text('Графік змін на тиждень')]),
                span(classes: 'br-day__dur', [.text('30 хв')]),
              ]),
            ]),
          ]),
          div(classes: 'br-day__row', [
            span(classes: 'br-day__time', [.text('15:00')]),
            div(classes: 'br-day__track', [
              span(classes: 'br-day__ghost', [.text('вільно · 45 хв')]),
              span(classes: 'br-day__task', [
                span([.text('Передрук замовлень у таблицю')]),
                span(classes: 'br-day__dur', [.text('45 хв')]),
              ]),
            ]),
          ]),
          div(classes: 'br-day__row', [
            span(classes: 'br-day__time', [.text('17:00')]),
            div(classes: 'br-day__track', [
              span(classes: 'br-day__ghost', [.text('вільно · 30 хв')]),
              span(classes: 'br-day__task', [
                span([.text('Однакові питання клієнтів')]),
                span(classes: 'br-day__dur', [.text('30 хв')]),
              ]),
            ]),
          ]),
          div(classes: 'br-day__row', [
            span(classes: 'br-day__time', [.text('20:30')]),
            div(classes: 'br-day__track', [
              span(classes: 'br-day__ghost', [.text('вільно · 1 год')]),
              span(classes: 'br-day__task', [
                span([.text('Директ після закриття')]),
                span(classes: 'br-day__dur', [.text('1 год')]),
              ]),
            ]),
          ]),
          div(
            classes: 'br-day__sum',
            attributes: {'aria-live': 'polite'},
            [
              p(classes: 'br-day__before', [
                .text('Рутина забирає у вас '),
                span(classes: 'br-day__big', [.text('4 год 45 хв')]),
                .text(' щодня.'),
              ]),
              p(classes: 'br-day__after', [
                .text('AI бере це на себе. Вам лишається ~30 хв на перевірку, а це '),
                span(classes: 'br-day__big', [.text('+4 год 15 хв')]),
                .text(' щодня.'),
              ]),
            ],
          ),
        ],
      ),
    ]);
  }
}
