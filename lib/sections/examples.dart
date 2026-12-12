import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/examples_tabs.dart';

/// Блок 04 · Приклади.
class ExamplesSection extends StatelessComponent {
  const ExamplesSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'examples', classes: 'br-sec br-sec--alt', [
      div(classes: 'br-wrap', [
        div(classes: 'br-head br-reveal', [
          p(classes: 'br-label', [
            span(classes: 'br-label__index', [.text('04 / 12')]),
            span(classes: 'br-label__rule', attributes: {'aria-hidden': 'true'}, []),
            .text('Приклади'),
          ]),
          h2(classes: 'br-h2', [.text('Впізнайте свій бізнес')]),
          p(classes: 'br-p', [
            .text(
              'Я працюю з будь-яким бізнесом. Ось як це виглядає в кількох із них. Цифри на схемах — демо-сценарій, а не реальний кейс.',
            ),
          ]),
        ]),
        const ExamplesTabs(),
      ]),
    ]);
  }
}
