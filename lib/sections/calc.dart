import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/calculator.dart';

/// Блок 08 · Скільки коштує рутина.
class CalcSection extends StatelessComponent {
  const CalcSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'calc', classes: 'br-sec br-sec--alt', [
      div(classes: 'br-wrap', [
        div(classes: 'br-head br-reveal', [
          p(classes: 'br-label', [
            span(classes: 'br-label__index', [.text('08 / 12')]),
            span(classes: 'br-label__rule', attributes: {'aria-hidden': 'true'}, []),
            .text('Скільки коштує рутина'),
          ]),
          h2(classes: 'br-h2', [.text('Порахуйте, скільки вам коштує рутина')]),
          p(classes: 'br-p', [
            .text('Рухайте повзунки — цифри зміняться одразу. Це груба оцінка, точну порахуємо разом.'),
          ]),
        ]),
        const Calculator(),
      ]),
    ]);
  }
}
