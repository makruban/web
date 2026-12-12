import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:universal_web/web.dart' as web;

import '../constants/format.dart';

/// Калькулятор «Скільки коштує рутина»: чотири повзунки й три результати.
@client
class Calculator extends StatefulComponent {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  int reqs = 1200;
  int mins = 6;
  int rate = 250;
  int avg = 2400;

  int _val(web.Event e) => int.tryParse((e.target as web.HTMLInputElement).value) ?? 0;

  void onReqs(web.Event e) => setState(() => reqs = _val(e));
  void onMins(web.Event e) => setState(() => mins = _val(e));
  void onRate(web.Event e) => setState(() => rate = _val(e));
  void onAvg(web.Event e) => setState(() => avg = _val(e));

  double get hours => reqs * mins / 60;
  String get reqsOut => fmtNumber(reqs);
  String get minsOut => '$mins хв';
  String get rateOut => fmtMoney(rate);
  String get avgOut => fmtMoney(avg);
  String get hoursOut => '${fmtNumber(hours)} год';
  String get costOut => fmtMoney(hours * rate);
  String get lossOut => fmtMoney(reqs * 0.01 * avg);

  @override
  Component build(BuildContext context) {
    return div(classes: 'br-calcGrid', [
      div(classes: 'br-calcIn', [
        div(classes: 'br-range', [
          div(classes: 'br-range__top', [
            Component.element(
              tag: 'label',
              classes: 'br-range__label',
              attributes: {'for': 'calc-reqs'},
              children: [.text('Однакових звернень або дій на місяць')],
            ),
            Component.element(
              tag: 'output',
              classes: 'br-range__value',
              attributes: {'for': 'calc-reqs'},
              children: [.text(reqsOut)],
            ),
          ]),
          Component.element(
            tag: 'input',
            classes: 'br-range__input',
            id: 'calc-reqs',
            attributes: {'type': 'range', 'min': '50', 'max': '10000', 'step': '50', 'value': '$reqs'},
            events: {'input': onReqs},
          ),
        ]),
        div(classes: 'br-range', [
          div(classes: 'br-range__top', [
            Component.element(
              tag: 'label',
              classes: 'br-range__label',
              attributes: {'for': 'calc-mins'},
              children: [.text('Хвилин на одне таке звернення')],
            ),
            Component.element(
              tag: 'output',
              classes: 'br-range__value',
              attributes: {'for': 'calc-mins'},
              children: [.text(minsOut)],
            ),
          ]),
          Component.element(
            tag: 'input',
            classes: 'br-range__input',
            id: 'calc-mins',
            attributes: {'type': 'range', 'min': '1', 'max': '60', 'step': '1', 'value': '$mins'},
            events: {'input': onMins},
          ),
        ]),
        div(classes: 'br-range', [
          div(classes: 'br-range__top', [
            Component.element(
              tag: 'label',
              classes: 'br-range__label',
              attributes: {'for': 'calc-rate'},
              children: [.text('Скільки коштує година працівника')],
            ),
            Component.element(
              tag: 'output',
              classes: 'br-range__value',
              attributes: {'for': 'calc-rate'},
              children: [.text(rateOut)],
            ),
          ]),
          Component.element(
            tag: 'input',
            classes: 'br-range__input',
            id: 'calc-rate',
            attributes: {'type': 'range', 'min': '80', 'max': '1500', 'step': '10', 'value': '$rate'},
            events: {'input': onRate},
          ),
        ]),
        div(classes: 'br-range', [
          div(classes: 'br-range__top', [
            Component.element(
              tag: 'label',
              classes: 'br-range__label',
              attributes: {'for': 'calc-avg'},
              children: [.text('Середній чек')],
            ),
            Component.element(
              tag: 'output',
              classes: 'br-range__value',
              attributes: {'for': 'calc-avg'},
              children: [.text(avgOut)],
            ),
          ]),
          Component.element(
            tag: 'input',
            classes: 'br-range__input',
            id: 'calc-avg',
            attributes: {'type': 'range', 'min': '100', 'max': '50000', 'step': '100', 'value': '$avg'},
            events: {'input': onAvg},
          ),
        ]),
      ]),
      div(classes: 'br-calcOut', [
        div(classes: 'br-result', [
          span(classes: 'br-result__label', [.text('Годин на рутину щомісяця')]),
          span(classes: 'br-result__value', [.text(hoursOut)]),
        ]),
        div(classes: 'br-result', [
          span(classes: 'br-result__label', [.text('Скільки це коштує щомісяця')]),
          span(classes: 'br-result__value br-result__value--accent', [.text(costOut)]),
        ]),
        div(classes: 'br-result', [
          span(classes: 'br-result__label', [
            .text('Скільки можете втрачати, якщо 1 зі 100 звернень лишається без відповіді'),
          ]),
          span(classes: 'br-result__value', [.text(lossOut)]),
          span(classes: 'br-mono', styles: Styles(raw: {'font-size': '12px', 'color': 'var(--ink-muted)'}), [
            .text('на місяць'),
          ]),
        ]),
        div(
          styles: Styles(
            raw: {
              'display': 'flex',
              'flex-wrap': 'wrap',
              'align-items': 'center',
              'justify-content': 'space-between',
              'gap': '16px',
              'padding-top': '8px',
            },
          ),
          [
            span(classes: 'br-mono', styles: Styles(raw: {'font-size': '12px', 'color': 'var(--ink-muted)'}), [
              .text('Оцінка орієнтовна. Точні цифри — після тижня у вашому бізнесі.'),
            ]),
            a(href: '#contact', classes: 'br-btn br-btn--primary', [
              .text('Обговорити мої цифри '),
              span(classes: 'br-btn__arrow', attributes: {'aria-hidden': 'true'}, [.text('→')]),
            ]),
          ],
        ),
      ]),
    ]);
  }
}
