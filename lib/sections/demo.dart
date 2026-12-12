import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/chat_demo.dart';

/// Блок 07 · Живе демо.
class DemoSection extends StatelessComponent {
  const DemoSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'demo', classes: 'br-sec', [
      div(classes: 'br-wrap', [
        div(classes: 'br-head br-reveal', [
          p(classes: 'br-label', [
            span(classes: 'br-label__index', [.text('07 / 12')]),
            span(classes: 'br-label__rule', attributes: {'aria-hidden': 'true'}, []),
            .text('Живе демо'),
          ]),
          h2(classes: 'br-h2', styles: Styles(raw: {'max-width': '24ch'}), [
            .text('Так працює AI-помічник інтернет-магазину'),
          ]),
          p(classes: 'br-p', [
            .text(
              'Натисніть на питання покупця й подивіться, як AI радить розмір, перевіряє наявність і передає замовлення менеджеру. Праворуч — що бачить власник.',
            ),
          ]),
        ]),
        const ChatDemo(),
      ]),
    ]);
  }
}
