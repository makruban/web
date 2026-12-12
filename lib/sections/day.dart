import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/day_demo.dart';

/// Блок 02 · Ваш день.
class DaySection extends StatelessComponent {
  const DaySection({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'day', classes: 'br-sec br-sec--alt', [
      div(classes: 'br-wrap', [
        div(classes: 'br-head br-reveal', [
          p(classes: 'br-label', [
            span(classes: 'br-label__index', [.text('02 / 12')]),
            span(classes: 'br-label__rule', attributes: {'aria-hidden': 'true'}, []),
            .text('Ваш день'),
          ]),
          h2(classes: 'br-h2', [.text('Скільки вашого дня забирає рутина?')]),
          p(classes: 'br-p', [
            .text(
              'Відповіді на однакові питання, підрахунок залишків, звіти, передрук замовлень. Це потрібна робота, але її може робити AI. А ви — займатися бізнесом.',
            ),
          ]),
        ]),
        const DayDemo(),
      ]),
    ]);
  }
}
