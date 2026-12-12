import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/contact_form.dart';

/// Блок 12 · Розмова.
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
          div(classes: 'br-head br-reveal', [
            p(classes: 'br-label', [
              span(classes: 'br-label__index', [.text('12 / 12')]),
              span(classes: 'br-label__rule', attributes: {'aria-hidden': 'true'}, []),
              .text('Розмова'),
            ]),
            h2(classes: 'br-h2', styles: Styles(raw: {'font-size': 'clamp(34px, 4.4vw, 60px)', 'max-width': '22ch'}), [
              .text('Розкажіть, що забирає час. За 30 хвилин скажу, що з цього можна віддати AI.'),
            ]),
            p(classes: 'br-lead', [.text('Без продажів і презентацій. Якщо AI вам не допоможе — так і скажу.')]),
          ]),
          div(classes: 'br-contactGrid', [
            div(
              classes: 'br-placeholder',
              styles: Styles(raw: {'min-height': '420px', 'gap': '8px', 'align-content': 'center'}),
              [
                span(styles: Styles(raw: {'font-size': '15px', 'color': 'var(--ink)'}), [
                  .text('[Календар Cal.com або Calendly]'),
                ]),
                span([.text('30 хвилин · відеодзвінок')]),
              ],
            ),
            const ContactForm(),
          ]),
        ]),
      ],
    );
  }
}
