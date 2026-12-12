import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// Блок 10 · Про мене.
class AboutSection extends StatelessComponent {
  const AboutSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'about', classes: 'br-sec br-sec--alt', [
      div(classes: 'br-wrap', [
        div(classes: 'br-aboutGrid br-reveal', [
          div(classes: 'br-placeholder', styles: Styles(raw: {'aspect-ratio': '4 / 5', 'min-height': '280px'}), [
            .text('[Ваше робоче фото]'),
          ]),
          div(styles: Styles(raw: {'display': 'flex', 'flex-direction': 'column', 'min-width': '0'}), [
            p(classes: 'br-label', [
              span(classes: 'br-label__index', [.text('10 / 12')]),
              span(classes: 'br-label__rule', attributes: {'aria-hidden': 'true'}, []),
              .text('Про мене'),
            ]),
            h2(classes: 'br-h2', [.text('[Ім\'я Прізвище]')]),
            p(
              classes: 'br-mono',
              styles: Styles(raw: {'margin': '12px 0 0', 'font-size': '13px', 'color': 'var(--accent-ink)'}),
              [.text('AI-інженер з впровадження · [Місто]')],
            ),
            p(classes: 'br-lead', styles: Styles(raw: {'color': 'var(--ink)'}), [
              .text(
                '[3–4 речення від першої особи: хто ви, що вже впровадили, чому працюєте всередині бізнесу клієнта.]',
              ),
            ]),
            div(classes: 'br-cols3', styles: Styles(raw: {'margin-top': '40px', 'gap': '24px'}), [
              div(classes: 'br-fig', styles: Styles(raw: {'gap': '8px'}), [
                span(classes: 'br-fig__value', styles: Styles(raw: {'font-size': '36px'}), [.text('[N]')]),
                span(classes: 'br-fig__source', [.text('[років у розробці]')]),
              ]),
              div(classes: 'br-fig', styles: Styles(raw: {'gap': '8px'}), [
                span(classes: 'br-fig__value', styles: Styles(raw: {'font-size': '36px'}), [.text('[N]')]),
                span(classes: 'br-fig__source', [.text('[впроваджених рішень]')]),
              ]),
              div(classes: 'br-fig', styles: Styles(raw: {'gap': '8px'}), [
                span(classes: 'br-fig__value', styles: Styles(raw: {'font-size': '36px'}), [.text('[N]')]),
                span(classes: 'br-fig__source', [.text('[галузей]')]),
              ]),
            ]),
            div(styles: Styles(raw: {'display': 'flex', 'flex-wrap': 'wrap', 'gap': '12px', 'margin-top': '40px'}), [
              a(href: '#', classes: 'br-btn', [.text('LinkedIn')]),
              a(href: '#', classes: 'br-btn', [.text('Telegram-канал')]),
            ]),
          ]),
        ]),
      ]),
    ]);
  }
}
