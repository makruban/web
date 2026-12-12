import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:universal_web/web.dart' as web;

/// Форма запису на розмову.
/// Поки що демо: після надсилання лише показує подяку. Куди надсилати заявки — див. TODO.md.
@client
class ContactForm extends StatefulComponent {
  const ContactForm({super.key});

  @override
  State<ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<ContactForm> {
  bool sent = false;
  bool get notSent => !sent;

  void onSubmit(web.Event e) {
    e.preventDefault();
    setState(() => sent = true);
  }

  @override
  Component build(BuildContext context) {
    return div(classes: 'br-formbox', [
      if (notSent)
        Component.element(
          tag: 'form',
          styles: Styles(raw: {'display': 'flex', 'flex-direction': 'column', 'gap': '16px'}),
          events: {'submit': onSubmit},
          children: [
            div(classes: 'br-field', [
              Component.element(
                tag: 'label',
                classes: 'br-field__label',
                attributes: {'for': 'f-name'},
                children: [.text('Як вас звати')],
              ),
              Component.element(
                tag: 'input',
                classes: 'br-field__input',
                id: 'f-name',
                attributes: {'name': 'name', 'type': 'text', 'autocomplete': 'name'},
              ),
            ]),
            div(classes: 'br-field', [
              Component.element(
                tag: 'label',
                classes: 'br-field__label',
                attributes: {'for': 'f-company'},
                children: [.text('Ваш бізнес')],
              ),
              Component.element(
                tag: 'input',
                classes: 'br-field__input',
                id: 'f-company',
                attributes: {
                  'name': 'company',
                  'type': 'text',
                  'autocomplete': 'organization',
                  'placeholder': 'Кавʼярня, мережа пекарень, виробництво…',
                },
              ),
            ]),
            div(classes: 'br-field', [
              Component.element(
                tag: 'label',
                classes: 'br-field__label',
                attributes: {'for': 'f-process'},
                children: [.text('Що забирає найбільше часу?')],
              ),
              Component.element(
                tag: 'textarea',
                classes: 'br-field__input',
                id: 'f-process',
                attributes: {
                  'name': 'process',
                  'placeholder': 'Наприклад: щовечора відповідаємо в директі, щотижня рахуємо залишки',
                },
              ),
            ]),
            Component.element(
              tag: 'button',
              classes: 'br-btn br-btn--primary br-btn--block',
              attributes: {'type': 'submit'},
              children: [
                .text('Записатися на розмову '),
                span(classes: 'br-btn__arrow', attributes: {'aria-hidden': 'true'}, [.text('→')]),
              ],
            ),
          ],
        ),
      if (sent)
        div(
          styles: Styles(raw: {'display': 'flex', 'flex-direction': 'column', 'gap': '12px', 'padding': '8px 0'}),
          attributes: {'role': 'status'},
          [
            span(classes: 'br-status br-status--live', styles: Styles(raw: {'align-self': 'flex-start'}), [
              span(classes: 'br-status__dot', attributes: {'aria-hidden': 'true'}, []),
              .text('OK'),
            ]),
            p(styles: Styles(raw: {'margin': '0', 'font-size': '17px'}), [
              .text('Дякую! Це демо-форма: підключіть її до пошти чи CRM.'),
            ]),
          ],
        ),
      div(
        styles: Styles(
          raw: {
            'display': 'flex',
            'flex-direction': 'column',
            'gap': '12px',
            'margin-top': '24px',
            'padding-top': '24px',
            'border-top': '1px solid var(--line)',
          },
        ),
        [
          span(classes: 'br-label', [.text('Або напишіть у месенджер')]),
          div(styles: Styles(raw: {'display': 'flex', 'flex-wrap': 'wrap', 'gap': '8px'}), [
            a(href: '#', classes: 'br-btn', [.text('Telegram')]),
            a(href: '#', classes: 'br-btn', [.text('Viber')]),
            a(href: '#', classes: 'br-btn', [.text('WhatsApp')]),
          ]),
          p(
            classes: 'br-mono',
            styles: Styles(raw: {'margin': '4px 0 0', 'font-size': '13px', 'color': 'var(--ink-muted)'}),
            [.text('[email] · [телефон]')],
          ),
        ],
      ),
    ]);
  }
}
