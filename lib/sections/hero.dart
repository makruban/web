import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// Блок 01 · Перший екран.
class HeroSection extends StatelessComponent {
  const HeroSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'top', classes: 'br-gridbg', styles: Styles(raw: {'padding': '96px 0 104px'}), [
      div(classes: 'br-wrap', [
        div(classes: 'br-heroGrid', [
          div(styles: Styles(raw: {'display': 'flex', 'flex-direction': 'column', 'min-width': '0'}), [
            p(classes: 'br-label', [
              span(classes: 'br-label__index', [.text('01 / 11')]),
              span(classes: 'br-label__rule', attributes: {'aria-hidden': 'true'}, []),
              .text('AI для бізнесу · [Місто]'),
            ]),
            h1(classes: 'br-h1', [
              .text('AI, який бере рутину вашого бізнесу '),
              em([.text('на себе')]),
            ]),
            p(classes: 'br-lead', [
              .text(
                'Працюю поруч із вашою командою: розбираюся, як у вас усе працює, налаштовую AI під ваші процеси і лишаюся з вами, поки він не почне економити гроші.',
              ),
            ]),
            p(
              classes: 'br-mono',
              styles: Styles(
                raw: {'margin': '20px 0 0', 'font-size': '14px', 'line-height': '1.5', 'color': 'var(--ink)'},
              ),
              [.text('Кавʼярня, мережа пекарень чи завод — неважливо. Важливо, що забирає час у вас і ваших людей.')],
            ),
            div(styles: Styles(raw: {'display': 'flex', 'flex-wrap': 'wrap', 'gap': '12px', 'margin-top': '36px'}), [
              a(href: '#contact', classes: 'br-btn br-btn--primary', [
                .text('Розповісти, що забирає час '),
                span(classes: 'br-btn__arrow', attributes: {'aria-hidden': 'true'}, [.text('→')]),
              ]),
              a(href: '#examples', classes: 'br-btn', [.text('Подивитися приклади')]),
            ]),
            ul(classes: 'br-facts', [
              li(classes: 'br-fact', [.text('Ціна до початку роботи')]),
              li(classes: 'br-fact', [.text('Працює з тим, що у вас уже є')]),
              li(classes: 'br-fact', [.text('Одна людина від розмови до результату')]),
              li(classes: 'br-fact', [.text('Усі доступи й налаштування — ваші')]),
            ]),
          ]),
          div(styles: Styles(raw: {'display': 'flex', 'flex-direction': 'column', 'gap': '12px', 'min-width': '0'}), [
            div(classes: 'br-chat br-morning', [
              div(classes: 'br-chat__head', [
                div(classes: 'br-chat__avatar', attributes: {'aria-hidden': 'true'}, [.text('AI')]),
                div(classes: 'br-chat__who', [
                  span(classes: 'br-chat__name', [.text('AI-помічник кавʼярні «[Назва]»')]),
                  span(classes: 'br-chat__meta', [.text('Telegram · сьогодні, 07:30')]),
                ]),
              ]),
              div(classes: 'br-chat__log', [
                div(classes: 'br-msg br-msg--bot br-pop', [.text('Доброго ранку! Поки ви спали:')]),
                ul(classes: 'br-morning__list', [
                  li(classes: 'br-morning__item br-pop', [
                    span(classes: 'br-mk', attributes: {'aria-hidden': 'true'}, []),
                    .text('відповів на 14 питань в Instagram і Telegram'),
                  ]),
                  li(classes: 'br-morning__item br-pop', [
                    span(classes: 'br-mk', attributes: {'aria-hidden': 'true'}, []),
                    .text('прийняв 3 передзамовлення на торти'),
                  ]),
                  li(classes: 'br-morning__item br-pop', [
                    span(classes: 'br-mk br-mk--warn', attributes: {'aria-hidden': 'true'}, []),
                    .text('1 відгук у Google чекає на вашу відповідь'),
                  ]),
                ]),
                div(classes: 'br-msg br-msg--bot br-pop', [
                  .text(
                    'Вчорашній виторг — [18 450 ₴]. Молоко закінчиться завтра, замовлення постачальнику готове. Підтвердити?',
                  ),
                ]),
              ]),
              div(classes: 'br-chat__replies', [
                a(
                  href: '#examples',
                  classes: 'br-chip br-chip--action',
                  styles: Styles(raw: {'text-decoration': 'none'}),
                  [.text('Як це працює')],
                ),
              ]),
            ]),
            p(classes: 'br-morning__note', [
              .text('Демо-сценарій: так може виглядати ранок власника кавʼярні з AI-помічником.'),
            ]),
          ]),
        ]),
      ]),
    ]);
  }
}
