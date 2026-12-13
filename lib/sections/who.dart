import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// Блок 05 · Хто я простими словами.
class WhoSection extends StatelessComponent {
  const WhoSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'who', classes: 'br-sec', [
      div(classes: 'br-wrap', [
        div(classes: 'br-head br-reveal', [
          p(classes: 'br-label', [
            span(classes: 'br-label__index', [.text('05 / 11')]),
            span(classes: 'br-label__rule', attributes: {'aria-hidden': 'true'}, []),
            .text('Хто я простими словами'),
          ]),
          h2(classes: 'br-h2', [.text('Не продаю програму. Вбудовую AI у вашу роботу.')]),
          p(classes: 'br-lead', [
            .text(
              'Знаєте, як впроваджують облікову систему? Людина приходить, вивчає, як у вас ведуть справи, налаштовує все під вас і навчає персонал. Я роблю те саме зі штучним інтелектом — і сам пишу все, що для цього потрібно.',
            ),
          ]),
          p(
            classes: 'br-mono',
            styles: Styles(
              raw: {'margin': '20px 0 0', 'font-size': '13px', 'line-height': '1.5', 'color': 'var(--ink-muted)'},
            ),
            [
              .text(
                'У світі цю роль називають Forward Deployed Engineer — так працюють інженери OpenAI та Anthropic, які впроваджують AI у компаніях клієнтів.',
              ),
            ],
          ),
        ]),
        div(classes: 'br-paths', [
          div(classes: 'br-path', [
            p(classes: 'br-path__k', [.text('Шлях 1')]),
            Component.element(
              tag: 'svg',
              attributes: {'viewBox': '0 0 240 64', 'aria-hidden': 'true'},
              children: [
                Component.element(tag: 'path', classes: 'br-path__line', attributes: {'d': 'M8 32 H150'}),
                Component.element(
                  tag: 'path',
                  classes: 'br-path__end',
                  attributes: {'d': 'M166 22 l18 20 M184 22 l-18 20'},
                ),
              ],
            ),
            h3(classes: 'br-h3', [.text('Купити програму')]),
            p(classes: 'br-small', [.text('Купили — і розбирайтеся самі. Часто так і лежить неналаштованою.')]),
          ]),
          div(classes: 'br-path', [
            p(classes: 'br-path__k', [.text('Шлях 2')]),
            Component.element(
              tag: 'svg',
              attributes: {'viewBox': '0 0 240 64', 'aria-hidden': 'true'},
              children: [
                Component.element(
                  tag: 'path',
                  classes: 'br-path__line',
                  attributes: {'d': 'M8 32 L40 12 L72 52 L104 12 L136 52 L168 12 L200 52 L232 32'},
                ),
              ],
            ),
            h3(classes: 'br-h3', [.text('Найняти агенцію')]),
            p(classes: 'br-small', [
              .text(
                'Менеджер, підрядники, передачі між людьми. Довго, дорого, і ніхто не відповідає за результат повністю.',
              ),
            ]),
          ]),
          div(classes: 'br-path br-path--me', [
            p(classes: 'br-path__k', [.text('Шлях 3 · так працюю я')]),
            Component.element(
              tag: 'svg',
              attributes: {'viewBox': '0 0 240 64', 'aria-hidden': 'true'},
              children: [
                Component.element(tag: 'path', classes: 'br-path__line', attributes: {'d': 'M8 32 H212'}),
                Component.element(tag: 'path', classes: 'br-path__end', attributes: {'d': 'M212 32 V8'}),
                Component.element(
                  tag: 'path',
                  classes: 'br-path__flag',
                  attributes: {'d': 'M212 8 h22 l-6 7 l6 7 h-22 z'},
                ),
              ],
            ),
            h3(classes: 'br-h3', [.text('Інженер поруч')]),
            p(classes: 'br-small', [
              .text(
                'Одна людина від першої розмови до результату. Працюю у вашому бізнесі, поки AI не почне економити гроші.',
              ),
            ]),
          ]),
        ]),
      ]),
    ]);
  }
}
