import 'dart:async';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:universal_web/web.dart' as web;

import '../constants/motion.dart';

import '../data/chat_script.dart';

/// Живе демо: чат AI-консультанта інтернет-магазину і панель «Що бачить власник».
/// Сценарій розмови — у lib/data/chat_script.dart.
@client
class ChatDemo extends StatefulComponent {
  const ChatDemo({super.key});

  @override
  State<ChatDemo> createState() => _ChatDemoState();
}

class _Msg {
  const _Msg({
    this.isUser = false,
    this.isBot = false,
    this.isTyping = false,
    this.hasProducts = false,
    this.text = '',
  });
  final bool isUser, isBot, isTyping, hasProducts;
  final String text;
}

class _Chip {
  const _Chip(this.label, this.pick);
  final String label;
  final void Function(web.Event) pick;
}

class _Row {
  const _Row(this.k, this.v);
  final String k, v;
}

class _ChatDemoState extends State<ChatDemo> {
  List<String> trail = ['start'];
  bool pending = false;
  Timer? _timer;

  String get last => trail.last;

  void go(String to) {
    _timer?.cancel();
    if (to == 'start') {
      setState(() {
        trail = ['start'];
        pending = false;
      });
    } else if (reducedMotion()) {
      setState(() {
        trail = [...trail, to];
        pending = false;
      });
    } else {
      setState(() {
        trail = [...trail, to];
        pending = true;
      });
      _timer = Timer(const Duration(milliseconds: 900), () {
        if (mounted) setState(() => pending = false);
        _scrollLog();
      });
    }
    _scrollLog();
  }

  void _scrollLog() {
    if (!kIsWeb) return;
    Future(() {
      final log = web.document.querySelector('.br-demoLog');
      if (log != null) log.scrollTop = log.scrollHeight;
    });
  }

  void callHuman(web.Event _) {
    if (last != 'c1' && !pending) go('c1');
  }

  List<_Msg> get msgs {
    final out = <_Msg>[];
    for (var i = 0; i < trail.length; i++) {
      final n = chatNodes[trail[i]]!;
      final isLast = i == trail.length - 1;
      if (n.user != null) out.add(_Msg(isUser: true, text: n.user!));
      if (isLast && pending) {
        out.add(const _Msg(isTyping: true));
        continue;
      }
      out.add(_Msg(isBot: true, text: n.bot));
      if (n.products) out.add(const _Msg(hasProducts: true));
    }
    return out;
  }

  List<_Chip> get chips =>
      pending ? const [] : [for (final c in chatNodes[last]!.chips) _Chip(c.label, (_) => go(c.to))];

  List<_Row> get ownerRows {
    final o = chatNodes[last]!.owner;
    return [for (var i = 0; i < ownerKeys.length; i++) _Row(ownerKeys[i], o[i])];
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Component build(BuildContext context) {
    return div(classes: 'br-demoGrid', [
      section(
        classes: 'br-chat',
        attributes: {'aria-label': 'Демо чату AI-консультанта'},
        [
          div(classes: 'br-chat__head', [
            div(classes: 'br-chat__avatar', attributes: {'aria-hidden': 'true'}, [.text('Л')]),
            div(classes: 'br-chat__who', [
              span(classes: 'br-chat__name', [.text('Ліна, AI-консультант')]),
              span(classes: 'br-chat__meta', [.text('[NORD Outerwear] · відповідає за 2 сек')]),
            ]),
            Component.element(
              tag: 'button',
              classes: 'br-btn br-btn--ghost',
              styles: Styles(raw: {'font-size': '14px'}),
              attributes: {'type': 'button'},
              events: {'click': callHuman},
              children: [.text('Покликати менеджера')],
            ),
          ]),
          div(
            classes: 'br-chat__log br-demoLog',
            attributes: {'aria-live': 'polite'},
            [
              for (final m in msgs) ...<Component>[
                if (m.isUser) div(classes: 'br-msg br-msg--user', [.text(m.text)]),
                if (m.isBot) div(classes: 'br-msg br-msg--bot', [.text(m.text)]),
                if (m.isTyping)
                  div(
                    classes: 'br-typing',
                    attributes: {'role': 'img', 'aria-label': 'Ліна друкує'},
                    [span([]), span([]), span([])],
                  ),
                if (m.hasProducts)
                  div(classes: 'br-products', [
                    div(classes: 'br-product', [
                      div(classes: 'br-product__img', [.text('[фото]')]),
                      div(classes: 'br-product__body', [
                        span(classes: 'br-product__name', [.text('Парка «Arctic Urban»')]),
                        span(classes: 'br-product__meta', [.text('до −20 °C · вентиляційні блискавки')]),
                        span(classes: 'br-product__price', [.text('6 490 ₴')]),
                      ]),
                    ]),
                    div(classes: 'br-product', [
                      div(classes: 'br-product__img', [.text('[фото]')]),
                      div(classes: 'br-product__body', [
                        span(classes: 'br-product__name', [.text('Пуховик «City Light»')]),
                        span(classes: 'br-product__meta', [.text('до −15 °C · пакується в чохол')]),
                        span(classes: 'br-product__price', [.text('5 290 ₴')]),
                      ]),
                    ]),
                    div(classes: 'br-product', [
                      div(classes: 'br-product__img', [.text('[фото]')]),
                      div(classes: 'br-product__body', [
                        span(classes: 'br-product__name', [.text('Куртка «Storm Shell 3-в-1»')]),
                        span(classes: 'br-product__meta', [.text('знімна підкладка')]),
                        span(classes: 'br-product__price', [.text('6 990 ₴')]),
                      ]),
                    ]),
                  ]),
              ],
            ],
          ),
          div(classes: 'br-chat__replies', styles: Styles(raw: {'min-height': '60px'}), [
            for (final c in chips)
              Component.element(
                tag: 'button',
                classes: 'br-chip br-chip--action',
                attributes: {'type': 'button'},
                events: {'click': c.pick},
                children: [.text(c.label)],
              ),
          ]),
          div(classes: 'br-chat__compose', [
            Component.element(
              tag: 'label',
              classes: 'br-sr',
              attributes: {'for': 'demo-input'},
              children: [.text('Повідомлення')],
            ),
            Component.element(
              tag: 'input',
              classes: 'br-chat__input',
              id: 'demo-input',
              attributes: {'type': 'text', 'placeholder': 'Напишіть повідомлення…', 'disabled': ''},
            ),
            Component.element(
              tag: 'button',
              classes: 'br-btn br-btn--primary',
              attributes: {'type': 'button', 'disabled': ''},
              children: [.text('Надіслати')],
            ),
          ]),
          p(
            classes: 'br-mono',
            styles: Styles(
              raw: {'margin': '0', 'padding': '0 16px 14px', 'font-size': '12px', 'color': 'var(--ink-muted)'},
            ),
            [.text('Поле вводу в демо вимкнене — відповідайте кнопками.')],
          ),
        ],
      ),
      aside(
        classes: 'br-panel',
        attributes: {'aria-label': 'Що бачить власник'},
        [
          div(styles: Styles(raw: {'padding': '24px', 'display': 'flex', 'flex-direction': 'column', 'gap': '16px'}), [
            p(classes: 'br-label', styles: Styles(raw: {'margin': '0'}), [
              .text('Що бачить власник · Оновлюється з кожною відповіддю'),
            ]),
            dl(classes: 'br-owner', [
              for (final r in ownerRows)
                div(classes: 'br-owner__row', [
                  dt([.text(r.k)]),
                  dd([.text(r.v)]),
                ]),
            ]),
          ]),
          div(styles: Styles(raw: {'padding': '0 24px 24px', 'margin-top': 'auto'}), [
            a(href: '#contact', classes: 'br-btn br-btn--primary br-btn--block', [
              .text('Хочу такого помічника '),
              span(classes: 'br-btn__arrow', attributes: {'aria-hidden': 'true'}, [.text('→')]),
            ]),
          ]),
        ],
      ),
    ]);
  }
}
