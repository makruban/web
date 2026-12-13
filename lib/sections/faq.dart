import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// Блок 11 · Питання.
class FaqSection extends StatelessComponent {
  const FaqSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'faq', classes: 'br-sec', [
      div(classes: 'br-wrap', [
        div(classes: 'br-faqGrid', [
          div(classes: 'br-reveal', [
            p(classes: 'br-label', [
              span(classes: 'br-label__index', [.text('10 / 11')]),
              span(classes: 'br-label__rule', attributes: {'aria-hidden': 'true'}, []),
              .text('Питання'),
            ]),
            h2(classes: 'br-h2', [.text('Що зазвичай питають власники')]),
          ]),
          div(classes: 'br-faq br-reveal', [
            details(
              classes: 'br-faq__item',
              attributes: {'open': ''},
              [
                summary(classes: 'br-faq__q', [.text('Мені потрібен IT-відділ?')]),
                p(classes: 'br-faq__a', [
                  .text('Ні. Я все налаштовую сам і навчаю ваших людей. Від вас — доступи й кілька годин на тиждень.'),
                ]),
              ],
            ),
            details(classes: 'br-faq__item', [
              summary(classes: 'br-faq__q', [.text('Це дорого?')]),
              p(classes: 'br-faq__a', [
                .text(
                  'Про ціну домовляємося до початку роботи. Почати можна з одного процесу, який забирає найбільше часу, і побачити результат до наступного кроку.',
                ),
              ]),
            ]),
            details(classes: 'br-faq__item', [
              summary(classes: 'br-faq__q', [.text('AI замінить моїх людей?')]),
              p(classes: 'br-faq__a', [
                .text(
                  'Ні. Він забирає рутину — однакові відповіді, підрахунки, передрук. Люди займаються клієнтами й тим, що потребує людини.',
                ),
              ]),
            ]),
            details(classes: 'br-faq__item', [
              summary(classes: 'br-faq__q', [.text('Мої працівники впораються?')]),
              p(classes: 'br-faq__a', [
                .text(
                  'AI-помічник працює там, де вони вже працюють: у Telegram, Instagram, касі чи таблиці. Навчання — частина моєї роботи.',
                ),
              ]),
            ]),
            details(classes: 'br-faq__item', [
              summary(classes: 'br-faq__q', [.text('А мої дані?')]),
              p(classes: 'br-faq__a', [
                .text(
                  'Підключаю лише те, що потрібно для задачі. Усі акаунти й доступи оформлені на вас, і ви будь-коли можете їх закрити.',
                ),
              ]),
            ]),
            details(classes: 'br-faq__item', [
              summary(classes: 'br-faq__q', [.text('А якщо не спрацює?')]),
              p(classes: 'br-faq__a', [
                .text(
                  'До старту домовляємося, яка цифра має змінитися, і перевіряємо її щотижня. [Ваша умова, якщо результату немає.]',
                ),
              ]),
            ]),
            details(classes: 'br-faq__item', [
              summary(classes: 'br-faq__q', [.text('У мене маленький бізнес. Це для мене?')]),
              p(classes: 'br-faq__a', [
                .text('Так. Інколи досить одного AI-помічника в Instagram, щоб у власника звільнилися вечори.'),
              ]),
            ]),
          ]),
        ]),
      ]),
    ]);
  }
}
