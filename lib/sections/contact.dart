import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/contact_form.dart';

/// Блок 12 · Контакт: проста форма «Напишіть мені».
/// Без календаря запису: людина пише, а я відповідаю сам.
class ContactSection extends StatelessComponent {
  const ContactSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(
      id: 'contact',
      classes: 'br-sec br-gridbg',
      styles: Styles(raw: {'border-top': '1px solid var(--line)'}),
      [
        div(classes: 'br-wrap', [
          div(classes: 'br-contact', [
            div(classes: 'br-head br-reveal', [
              p(classes: 'br-label', [
                span(classes: 'br-label__index', [.text('12 / 12')]),
                span(classes: 'br-label__rule', attributes: {'aria-hidden': 'true'}, []),
                .text('Контакт'),
              ]),
              h2(classes: 'br-h2', [.text('Напишіть мені')]),
            ]),
            const ContactForm(),
          ]),
        ]),
      ],
    );
  }
}
