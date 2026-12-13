import 'dart:convert';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:universal_web/js_interop.dart';
import 'package:universal_web/web.dart' as web;

import '../constants/contacts.dart';
import '../constants/nav.dart';

/// Форма запису на розмову.
/// Надсилає заявку посереднику (папка worker/), а той пересилає її в Telegram.
/// Адреса посередника — [leadEndpoint] у lib/constants/contacts.dart.
@client
class ContactForm extends StatefulComponent {
  const ContactForm({super.key});

  @override
  State<ContactForm> createState() => _ContactFormState();
}

/// offline — адреса посередника ще не задана: форма нічого не надсилає і просить написати в месенджер.
enum _Stage { idle, sending, sent, failed, offline }

/// Найбільша довжина полів. Ті самі значення перевіряє посередник (worker/src/index.js, LIMITS).
const _maxName = 100;
const _maxContact = 100;
const _maxCompany = 150;
const _maxProcess = 2000;

class _ContactFormState extends State<ContactForm> {
  _Stage stage = _Stage.idle;

  /// Коли форму показано: посередник позначає заявки, заповнені підозріло швидко.
  final _shownAt = DateTime.now();

  bool get showForm => stage != _Stage.sent;
  bool get sending => stage == _Stage.sending;

  String _value(String id) {
    final el = web.document.getElementById(id);
    if (el == null) return '';
    if (el.tagName == 'TEXTAREA') return (el as web.HTMLTextAreaElement).value;
    return (el as web.HTMLInputElement).value;
  }

  void onSubmit(web.Event e) {
    e.preventDefault();
    if (sending) return;
    _send();
  }

  Future<void> _send() async {
    if (leadEndpoint.isEmpty) {
      web.console.warn('Форма: не задана адреса посередника (leadEndpoint у lib/constants/contacts.dart).'.toJS);
      setState(() => stage = _Stage.offline);
      return;
    }
    setState(() => stage = _Stage.sending);
    var ok = false;
    try {
      final payload = jsonEncode({
        'name': _value('f-name'),
        'contact': _value('f-contact'),
        'company': _value('f-company'),
        'process': _value('f-process'),
        'website': _value('f-website'),
        'elapsed': DateTime.now().difference(_shownAt).inMilliseconds,
      });
      final headers = web.Headers()..append('Content-Type', 'application/json');
      final res = await web.window
          .fetch(
            leadEndpoint.toJS,
            web.RequestInit(
              method: 'POST',
              headers: headers,
              body: payload.toJS,
              signal: web.AbortSignal.timeout(15000),
            ),
          )
          .toDart;
      ok = res.ok;
    } catch (_) {
      ok = false;
    }
    setState(() => stage = ok ? _Stage.sent : _Stage.failed);
    if (ok) {
      // Форма зникла разом з кнопкою, тож переводимо фокус на подяку.
      Future(() => (web.document.getElementById('f-done') as web.HTMLElement?)?.focus());
    }
  }

  Component _field({
    required String id,
    required String name,
    required String label,
    required int maxLength,
    bool required = false,
    bool multiline = false,
    String? autocomplete,
    String? placeholder,
    String? hint,
  }) {
    return div(classes: 'br-field', [
      Component.element(
        tag: 'label',
        classes: 'br-field__label',
        attributes: {'for': id},
        children: [
          .text(label),
          if (hint != null) span(classes: 'br-field__hint', [.text(' $hint')]),
        ],
      ),
      Component.element(
        tag: multiline ? 'textarea' : 'input',
        classes: 'br-field__input',
        id: id,
        attributes: {
          'name': name,
          if (!multiline) 'type': 'text',
          'maxlength': '$maxLength',
          if (required) 'required': '',
          'autocomplete': ?autocomplete,
          'placeholder': ?placeholder,
        },
      ),
    ]);
  }

  @override
  Component build(BuildContext context) {
    return div(classes: 'br-formbox', [
      if (showForm)
        Component.element(
          tag: 'form',
          styles: Styles(raw: {'display': 'flex', 'flex-direction': 'column', 'gap': '16px'}),
          events: {'submit': onSubmit},
          children: [
            _field(
              id: 'f-name',
              name: 'name',
              label: 'Як вас звати',
              maxLength: _maxName,
              required: true,
              autocomplete: 'name',
            ),
            _field(
              id: 'f-contact',
              name: 'contact',
              label: 'Як з вами звʼязатися',
              maxLength: _maxContact,
              required: true,
              autocomplete: 'tel',
              placeholder: 'Телефон або @нік у Telegram',
            ),
            _field(
              id: 'f-company',
              name: 'company',
              label: 'Ваш бізнес',
              hint: '(необовʼязково)',
              maxLength: _maxCompany,
              autocomplete: 'organization',
              placeholder: 'Кавʼярня, мережа пекарень, виробництво…',
            ),
            _field(
              id: 'f-process',
              name: 'process',
              label: 'Що забирає найбільше часу?',
              hint: '(необовʼязково)',
              maxLength: _maxProcess,
              multiline: true,
              placeholder: 'Наприклад: щовечора відповідаємо в директі, щотижня рахуємо залишки',
            ),
            // Поле-пастка для ботів: людина його не бачить і не заповнює.
            div(
              classes: 'br-hp',
              attributes: {'aria-hidden': 'true'},
              [
                Component.element(
                  tag: 'label',
                  attributes: {'for': 'f-website'},
                  children: [.text('Сайт (не заповнюйте)')],
                ),
                Component.element(
                  tag: 'input',
                  id: 'f-website',
                  attributes: {'name': 'website', 'type': 'text', 'tabindex': '-1', 'autocomplete': 'off'},
                ),
              ],
            ),
            if (stage == _Stage.failed)
              p(
                classes: 'br-formError',
                attributes: {'role': 'alert'},
                [
                  .text('Не вдалося надіслати заявку. Спробуйте ще раз або напишіть мені в месенджер, кнопки нижче.'),
                ],
              ),
            if (stage == _Stage.offline)
              p(
                classes: 'br-formError',
                attributes: {'role': 'alert'},
                [
                  .text('Форма поки не приймає заявки. Напишіть мені, будь ласка, в месенджер, кнопки нижче.'),
                ],
              ),
            Component.element(
              tag: 'button',
              classes: 'br-btn br-btn--primary br-btn--block',
              attributes: {'type': 'submit', if (sending) 'aria-disabled': 'true'},
              children: [
                if (sending) .text('Надсилаю…'),
                if (!sending) ...[
                  .text('Записатися на розмову '),
                  span(classes: 'br-btn__arrow', attributes: {'aria-hidden': 'true'}, [.text('→')]),
                ],
              ],
            ),
            p(classes: 'br-formNote', [
              .text('Заявка приходить мені особисто в Telegram. Що я роблю з цими даними — у '),
              a(href: privacyHref, [.text('політиці конфіденційності')]),
              .text('.'),
            ]),
          ],
        ),
      if (stage == _Stage.sent)
        div(
          id: 'f-done',
          styles: Styles(raw: {'display': 'flex', 'flex-direction': 'column', 'gap': '12px', 'padding': '8px 0'}),
          attributes: {'role': 'status', 'tabindex': '-1'},
          [
            span(classes: 'br-status br-status--live', styles: Styles(raw: {'align-self': 'flex-start'}), [
              span(classes: 'br-status__dot', attributes: {'aria-hidden': 'true'}, []),
              .text('OK'),
            ]),
            p(styles: Styles(raw: {'margin': '0', 'font-size': '17px'}), [
              .text('Дякую! Заявка вже в мене. Напишу вам, щоб домовитися про час розмови.'),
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
            a(href: telegramHref, classes: 'br-btn', [.text('Telegram')]),
            a(href: viberHref, classes: 'br-btn', [.text('Viber')]),
            a(href: whatsappHref, classes: 'br-btn', [.text('WhatsApp')]),
          ]),
          p(
            classes: 'br-mono',
            styles: Styles(raw: {'margin': '4px 0 0', 'font-size': '13px', 'color': 'var(--ink-muted)'}),
            [.text('$emailText · $phoneText')],
          ),
        ],
      ),
    ]);
  }
}
