import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/screens_gallery.dart';

/// Блок 04 · Приклади: «Різні бізнеси, однакова рутина».
/// Галерея намальованих екранів: телефон, CRM, облік, панель мережі, записи.
/// Людина нічого не обирає, щоб побачити все; фільтри лише допомагають знайти своє.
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
          h2(classes: 'br-h2', [.text('Різні бізнеси, однакова рутина')]),
          p(classes: 'br-p sc-sub', [.text('Знайдіть свою і подивіться, що з нею може робити AI.')]),
          p(classes: 'br-p sc-lead', [
            .text(
              'Так AI-помічник виглядає у звичних програмах: на телефоні, в CRM і в обліку. '
              'Це ілюстрації з вигаданими даними — ваші екрани будуть під ваш процес.',
            ),
          ]),
        ]),
        const ScreensGallery(),
      ]),
    ]);
  }
}
