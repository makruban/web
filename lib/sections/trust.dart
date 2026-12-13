import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// Блок 09 · Без ризику.
class TrustSection extends StatelessComponent {
  const TrustSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'trust', classes: 'br-sec', [
      div(classes: 'br-wrap', [
        div(classes: 'br-head br-reveal', [
          p(classes: 'br-label', [
            span(classes: 'br-label__index', [.text('08 / 11')]),
            span(classes: 'br-label__rule', attributes: {'aria-hidden': 'true'}, []),
            .text('Без ризику'),
          ]),
          h2(classes: 'br-h2', [.text('Що ви отримуєте — і чим не ризикуєте')]),
        ]),
        div(
          classes: 'br-bento br-reveal',
          styles: Styles(raw: {'grid-template-columns': 'repeat(auto-fit, minmax(min(260px, 100%), 1fr))'}),
          [
            div(classes: 'br-tile', [
              span(classes: 'br-tile__n', [.text('01')]),
              h3(classes: 'br-h3', [.text('Ціна до початку роботи')]),
              p(classes: 'br-small', [
                .text('Спершу розбираємося у вашому бізнесі, потім домовляємося про ціну, і тільки тоді починаємо.'),
              ]),
            ]),
            div(classes: 'br-tile', [
              span(classes: 'br-tile__n', [.text('02')]),
              h3(classes: 'br-h3', [.text('Нічого не треба міняти')]),
              p(classes: 'br-small', [
                .text(
                  'Підключаю AI до того, що у вас уже є: каси, Telegram, Instagram, Google Таблиць, облікової системи.',
                ),
              ]),
            ]),
            div(classes: 'br-tile', [
              span(classes: 'br-tile__n', [.text('03')]),
              h3(classes: 'br-h3', [.text('Усе ваше')]),
              p(classes: 'br-small', [
                .text('Акаунти, доступи, налаштування й код оформлені на вас. Ви ні від кого не залежите.'),
              ]),
            ]),
            div(classes: 'br-tile', [
              span(classes: 'br-tile__n', [.text('04')]),
              h3(classes: 'br-h3', [.text('Результат у цифрах')]),
              p(classes: 'br-small', [
                .text(
                  'До старту домовляємося, що саме має змінитися: години, гроші чи швидкість відповіді клієнтам. І перевіряємо це щотижня. [Ваша умова, якщо результату немає.]',
                ),
              ]),
            ]),
          ],
        ),
      ]),
    ]);
  }
}
