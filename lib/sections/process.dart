import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// Блок 06 · Як це відбувається.
class ProcessSection extends StatelessComponent {
  const ProcessSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'process', classes: 'br-sec br-sec--alt', [
      div(classes: 'br-wrap', [
        div(classes: 'br-head br-reveal', [
          p(classes: 'br-label', [
            span(classes: 'br-label__index', [.text('06 / 11')]),
            span(classes: 'br-label__rule', attributes: {'aria-hidden': 'true'}, []),
            .text('Як це відбувається'),
          ]),
          h2(classes: 'br-h2', [.text('Чотири кроки. Від вас — кілька годин.')]),
        ]),
        ol(classes: 'br-steps br-reveal', [
          li(classes: 'br-step', [
            span(classes: 'br-step__n', [.text('1')]),
            h3(classes: 'br-h3', [.text('Розмова')]),
            p(classes: 'br-small', [
              .text(
                '30 хвилин, безкоштовно. Розповідаєте, що забирає час. Я чесно кажу, що з цього варто віддати AI, а що ні.',
              ),
            ]),
            span(classes: 'br-step__time', [.text('Ваш час: 30 хв')]),
          ]),
          li(classes: 'br-step', [
            span(classes: 'br-step__n', [.text('2')]),
            h3(classes: 'br-h3', [.text('Тиждень у вашому бізнесі')]),
            p(classes: 'br-small', [
              .text(
                'Дивлюся, як усе працює насправді: каса, месенджери, таблиці, люди. Рахуємо, скільки коштує рутина, і домовляємося про ціну.',
              ),
            ]),
            span(classes: 'br-step__time', [.text('Ваш час: ~2 год')]),
          ]),
          li(classes: 'br-step', [
            span(classes: 'br-step__n', [.text('3')]),
            h3(classes: 'br-h3', [.text('Запуск')]),
            p(classes: 'br-small', [
              .text('За [2–6] тижнів. Щотижня показую, що вже працює: ви бачите результат, а не звіти.'),
            ]),
            span(classes: 'br-step__time', [.text('Ваш час: 1 год на тиждень')]),
          ]),
          li(classes: 'br-step', [
            span(classes: 'br-step__n', [.text('4')]),
            h3(classes: 'br-h3', [.text('Поруч після запуску')]),
            p(classes: 'br-small', [
              .text('Навчаю ваших людей, стежу за цифрами, допрацьовую. Усі доступи й налаштування лишаються вашими.'),
            ]),
            span(classes: 'br-step__time', [.text('Ваш час: за потреби')]),
          ]),
        ]),
        p(
          classes: 'br-mono',
          styles: Styles(raw: {'margin': '32px 0 0', 'font-size': '13px', 'color': 'var(--ink-muted)'}),
          [.text('Ціна — до початку роботи · [ваші умови оплати]')],
        ),
      ]),
    ]);
  }
}
