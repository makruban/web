import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// Блок 03 · Чому саме зараз.
class WhySection extends StatelessComponent {
  const WhySection({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'why', classes: 'br-sec', [
      div(classes: 'br-wrap', [
        div(classes: 'br-head br-reveal', [
          p(classes: 'br-label', [
            span(classes: 'br-label__index', [.text('03 / 11')]),
            span(classes: 'br-label__rule', attributes: {'aria-hidden': 'true'}, []),
            .text('Чому саме зараз'),
          ]),
          h2(classes: 'br-h2', [.text('Людей бракує. Рутину можна віддати.')]),
        ]),
        div(classes: 'br-cols3 br-reveal', [
          figure(classes: 'br-fig', [
            span(classes: 'br-fig__label', [.text('Брак людей')]),
            span(classes: 'br-fig__value', [.text('67%')]),
            p(classes: 'br-fig__text', [.text('підприємств кажуть, що їм заважає брак працівників.')]),
            span(classes: 'br-fig__source', [.text('Опитування ІЕД, вересень 2026')]),
          ]),
          figure(classes: 'br-fig', [
            span(classes: 'br-fig__label', [.text('AI у бізнесі')]),
            span(classes: 'br-fig__value', [.text('23,4%')]),
            p(classes: 'br-fig__text', [
              .text('українських компаній уже використовують AI. Ще у 2025 році їх було 13,1%.'),
            ]),
            div(
              classes: 'br-bars',
              attributes: {'aria-hidden': 'true'},
              [
                div(classes: 'br-bar', [
                  span([.text('II кв. 2025')]),
                  span(classes: 'br-bar__track', [
                    span(
                      classes: 'br-bar__fill',
                      styles: Styles(raw: {'width': '13.1%'}),
                      [],
                    ),
                  ]),
                  span([.text('13,1%')]),
                ]),
                div(classes: 'br-bar br-bar--now', [
                  span([.text('III кв. 2026')]),
                  span(classes: 'br-bar__track', [
                    span(
                      classes: 'br-bar__fill',
                      styles: Styles(raw: {'width': '23.4%'}),
                      [],
                    ),
                  ]),
                  span([.text('23,4%')]),
                ]),
              ],
            ),
            span(classes: 'br-fig__source', [.text('Опитування НБУ, III квартал 2026')]),
          ]),
          blockquote(classes: 'br-quote', [
            p([
              .text(
                'AI не забирає роботу в людей, яких вам і так бракує. Він забирає рутину — і ваші люди роблять те, за що ви їм платите.',
              ),
            ]),
          ]),
        ]),
      ]),
    ]);
  }
}
