import 'dart:async';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:universal_web/web.dart' as web;

/// «Впізнайте свій бізнес»: вкладки з прикладами й анімованими схемами.
/// Кнопка «Повторити» перезапускає анімацію схеми.
@client
class ExamplesTabs extends StatefulComponent {
  const ExamplesTabs({super.key});

  @override
  State<ExamplesTabs> createState() => _ExamplesTabsState();
}

class _ExamplesTabsState extends State<ExamplesTabs> {
  String story = 'cafe';
  bool storyOn = true;
  Timer? _timer;

  String _tabCls(String k) => 'br-tab${story == k ? ' br-tab--on' : ''}';
  String get cafeCls => _tabCls('cafe');
  String get chainCls => _tabCls('chain');
  String get factoryCls => _tabCls('factory');
  String get shopCls => _tabCls('shop');
  bool get cafeSel => story == 'cafe';
  bool get chainSel => story == 'chain';
  bool get factorySel => story == 'factory';
  bool get shopSel => story == 'shop';
  bool get showCafe => storyOn && cafeSel;
  bool get showChain => storyOn && chainSel;
  bool get showFactory => storyOn && factorySel;
  bool get showShop => storyOn && shopSel;

  void _pick(String s) {
    _timer?.cancel();
    setState(() {
      story = s;
      storyOn = true;
    });
  }

  void pickCafe(web.Event _) => _pick('cafe');
  void pickChain(web.Event _) => _pick('chain');
  void pickFactory(web.Event _) => _pick('factory');
  void pickShop(web.Event _) => _pick('shop');

  void replay(web.Event _) {
    _timer?.cancel();
    setState(() => storyOn = false);
    _timer = Timer(const Duration(milliseconds: 60), () {
      if (mounted) setState(() => storyOn = true);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Component build(BuildContext context) {
    return div(classes: 'br-recog', [
      div(
        classes: 'br-tabs',
        attributes: {'role': 'tablist', 'aria-label': 'Приклади бізнесів'},
        [
          Component.element(
            tag: 'button',
            classes: cafeCls,
            attributes: {'type': 'button', 'role': 'tab', 'aria-selected': '$cafeSel', 'aria-controls': 'story-panel'},
            events: {'click': pickCafe},
            children: [.text('Кавʼярня')],
          ),
          Component.element(
            tag: 'button',
            classes: chainCls,
            attributes: {'type': 'button', 'role': 'tab', 'aria-selected': '$chainSel', 'aria-controls': 'story-panel'},
            events: {'click': pickChain},
            children: [.text('Мережа точок')],
          ),
          Component.element(
            tag: 'button',
            classes: factoryCls,
            attributes: {
              'type': 'button',
              'role': 'tab',
              'aria-selected': '$factorySel',
              'aria-controls': 'story-panel',
            },
            events: {'click': pickFactory},
            children: [.text('Виробництво')],
          ),
          Component.element(
            tag: 'button',
            classes: shopCls,
            attributes: {'type': 'button', 'role': 'tab', 'aria-selected': '$shopSel', 'aria-controls': 'story-panel'},
            events: {'click': pickShop},
            children: [.text('Інтернет-магазин')],
          ),
        ],
      ),
      div(
        classes: 'br-recog__body',
        id: 'story-panel',
        attributes: {'role': 'tabpanel'},
        [
          if (showCafe)
            div(classes: 'br-recog__panel', [
              div(classes: 'br-story', [
                div(classes: 'br-story__group', [
                  p(classes: 'br-story__k', [.text('Зараз')]),
                  ul([
                    li([
                      .text(
                        'Ви або бариста відповідаєте в Instagram про меню, години роботи й торти на замовлення — увечері й між гостями.',
                      ),
                    ]),
                    li([
                      .text(
                        'Щотижня рахуєте, скільки молока й зерна замовити, і все одно щось закінчується посеред ранку.',
                      ),
                    ]),
                  ]),
                ]),
                div(classes: 'br-story__group br-story__group--ai', [
                  p(classes: 'br-story__k br-story__k--ai', [.text('З AI-помічником')]),
                  ul([
                    li([.text('Помічник цілодобово відповідає в Instagram і Telegram і приймає передзамовлення.')]),
                    li([
                      .text(
                        'Щоранку ви отримуєте коротке повідомлення: вчорашній виторг, що продавалося, що закінчується. Замовлення постачальнику вже складене, лишається підтвердити.',
                      ),
                    ]),
                  ]),
                ]),
                p(classes: 'br-story__win', [.text('Вільні вечори — і жодного «молоко закінчилося» посеред ранку.')]),
              ]),
              div(classes: 'br-viz', [
                div(classes: 'br-viz__top', [
                  p(classes: 'br-viz__title', [.text('Поки ви спали')]),
                  Component.element(
                    tag: 'button',
                    classes: 'br-replay',
                    attributes: {'type': 'button'},
                    events: {'click': replay},
                    children: [.text('Повторити')],
                  ),
                ]),
                div(classes: 'br-night__sky', [
                  span(styles: Styles(raw: {'display': 'inline-flex', 'align-items': 'center', 'gap': '6px'}), [
                    Component.element(
                      tag: 'svg',
                      attributes: {
                        'width': '16',
                        'height': '16',
                        'viewBox': '0 0 24 24',
                        'fill': 'none',
                        'stroke': 'currentColor',
                        'stroke-width': '1.6',
                        'stroke-linecap': 'round',
                        'stroke-linejoin': 'round',
                        'aria-hidden': 'true',
                      },
                      children: [
                        Component.element(
                          tag: 'path',
                          attributes: {'d': 'M20 14.5A8.5 8.5 0 0 1 9.5 4a8.5 8.5 0 1 0 10.5 10.5z'},
                        ),
                      ],
                    ),
                    .text('22:00'),
                  ]),
                  span(classes: 'br-night__line', attributes: {'aria-hidden': 'true'}, []),
                  span(styles: Styles(raw: {'display': 'inline-flex', 'align-items': 'center', 'gap': '6px'}), [
                    .text('08:00'),
                    Component.element(
                      tag: 'svg',
                      attributes: {
                        'width': '16',
                        'height': '16',
                        'viewBox': '0 0 24 24',
                        'fill': 'none',
                        'stroke': 'currentColor',
                        'stroke-width': '1.6',
                        'stroke-linecap': 'round',
                        'aria-hidden': 'true',
                      },
                      children: [
                        Component.element(tag: 'circle', attributes: {'cx': '12', 'cy': '12', 'r': '4.5'}),
                        Component.element(tag: 'path', attributes: {'d': 'M12 2.5v2M12 19.5v2M2.5 12h2M19.5 12h2'}),
                      ],
                    ),
                  ]),
                ]),
                div(classes: 'br-night__evs', [
                  div(classes: 'br-night__ev br-pop', [
                    span(classes: 'br-night__t', [.text('22:14')]),
                    div(classes: 'br-night__msgs', [
                      span(classes: 'br-night__ch', [.text('Instagram')]),
                      div(classes: 'br-msg br-msg--user', [.text('Ви завтра працюєте з восьмої?')]),
                      div(classes: 'br-msg br-msg--bot br-pop', [.text('Так, з 8:00 до 21:00. Чекаємо на вас!')]),
                    ]),
                  ]),
                  div(classes: 'br-night__ev br-pop', [
                    span(classes: 'br-night__t', [.text('23:02')]),
                    div(classes: 'br-night__msgs', [
                      span(classes: 'br-night__ch', [.text('Telegram')]),
                      div(classes: 'br-msg br-msg--user', [.text('Можна замовити торт на суботу?')]),
                      div(classes: 'br-msg br-msg--bot br-pop', [
                        .text('Так! Записав передзамовлення: «Наполеон», субота, 12:00.'),
                      ]),
                    ]),
                  ]),
                  div(classes: 'br-night__ev br-pop', [
                    span(classes: 'br-night__t', [.text('01:47')]),
                    div(classes: 'br-night__msgs', [
                      span(classes: 'br-night__ch', [.text('Instagram')]),
                      div(classes: 'br-msg br-msg--user', [.text('У вас є безлактозне молоко?')]),
                      div(classes: 'br-msg br-msg--bot br-pop', [
                        .text('Є безлактозне й вівсяне — для будь-якого напою.'),
                      ]),
                    ]),
                  ]),
                  div(classes: 'br-night__ev br-pop', [
                    span(classes: 'br-night__t', [.text('06:55')]),
                    div(classes: 'br-night__msgs', [
                      span(classes: 'br-night__ch', [.text('Відгук у Google')]),
                      div(classes: 'br-msg br-msg--user', [.text('2 зірки: «Довго чекав на каву».')]),
                      div(classes: 'br-msg br-msg--bot br-pop', [.text('Передав власнику: потрібна ваша відповідь.')]),
                    ]),
                  ]),
                ]),
                div(classes: 'br-night__sum br-pop', [
                  span(classes: 'br-night__ch', [.text('07:30 · ранковий підсумок')]),
                  strong([.text('14 питань · 3 передзамовлення · 1 відгук чекає на вас')]),
                ]),
              ]),
            ]),
          if (showChain)
            div(classes: 'br-recog__panel', [
              div(classes: 'br-story', [
                div(classes: 'br-story__group', [
                  p(classes: 'br-story__k', [.text('Зараз')]),
                  ul([
                    li([.text('Скільки пекти на кожній точці, вирішують «на око». Увечері непродане списують.')]),
                    li([.text('Загальну картину по 40 точках ви бачите із запізненням — коли гроші вже втрачені.')]),
                  ]),
                ]),
                div(classes: 'br-story__group br-story__group--ai', [
                  p(classes: 'br-story__k br-story__k--ai', [.text('З AI-помічником')]),
                  ul([
                    li([.text('Щоранку кожна точка отримує план випічки з урахуванням дня тижня, погоди й свят.')]),
                    li([
                      .text('Вам — один звіт по всій мережі: де впали продажі, де забагато списань, що закінчується.'),
                    ]),
                  ]),
                ]),
                p(classes: 'br-story__win', [.text('Менше хліба в смітник — і це видно в грошах щомісяця.')]),
              ]),
              div(classes: 'br-viz', [
                div(classes: 'br-viz__top', [
                  p(classes: 'br-viz__title', [.text('40 точок — один ранковий звіт')]),
                  Component.element(
                    tag: 'button',
                    classes: 'br-replay',
                    attributes: {'type': 'button'},
                    events: {'click': replay},
                    children: [.text('Повторити')],
                  ),
                ]),
                p(classes: 'br-sr', [
                  .text(
                    'AI щоранку перевіряє всі 40 точок мережі й повідомляє власнику лише про три, які потребують уваги.',
                  ),
                ]),
                div(
                  classes: 'br-net__grid',
                  attributes: {'aria-hidden': 'true'},
                  [
                    span(classes: 'br-net__dot', [.text('01')]),
                    span(classes: 'br-net__dot', [.text('02')]),
                    span(classes: 'br-net__dot', [.text('03')]),
                    span(classes: 'br-net__dot', [.text('04')]),
                    span(classes: 'br-net__dot', [.text('05')]),
                    span(classes: 'br-net__dot', [.text('06')]),
                    span(classes: 'br-net__dot br-net__dot--bad', [.text('07')]),
                    span(classes: 'br-net__dot', [.text('08')]),
                    span(classes: 'br-net__dot', [.text('09')]),
                    span(classes: 'br-net__dot', [.text('10')]),
                    span(classes: 'br-net__dot', [.text('11')]),
                    span(classes: 'br-net__dot', [.text('12')]),
                    span(classes: 'br-net__dot', [.text('13')]),
                    span(classes: 'br-net__dot', [.text('14')]),
                    span(classes: 'br-net__dot', [.text('15')]),
                    span(classes: 'br-net__dot', [.text('16')]),
                    span(classes: 'br-net__dot', [.text('17')]),
                    span(classes: 'br-net__dot', [.text('18')]),
                    span(classes: 'br-net__dot', [.text('19')]),
                    span(classes: 'br-net__dot', [.text('20')]),
                    span(classes: 'br-net__dot', [.text('21')]),
                    span(classes: 'br-net__dot', [.text('22')]),
                    span(classes: 'br-net__dot br-net__dot--bad', [.text('23')]),
                    span(classes: 'br-net__dot', [.text('24')]),
                    span(classes: 'br-net__dot', [.text('25')]),
                    span(classes: 'br-net__dot', [.text('26')]),
                    span(classes: 'br-net__dot', [.text('27')]),
                    span(classes: 'br-net__dot', [.text('28')]),
                    span(classes: 'br-net__dot', [.text('29')]),
                    span(classes: 'br-net__dot', [.text('30')]),
                    span(classes: 'br-net__dot br-net__dot--bad', [.text('31')]),
                    span(classes: 'br-net__dot', [.text('32')]),
                    span(classes: 'br-net__dot', [.text('33')]),
                    span(classes: 'br-net__dot', [.text('34')]),
                    span(classes: 'br-net__dot', [.text('35')]),
                    span(classes: 'br-net__dot', [.text('36')]),
                    span(classes: 'br-net__dot', [.text('37')]),
                    span(classes: 'br-net__dot', [.text('38')]),
                    span(classes: 'br-net__dot', [.text('39')]),
                    span(classes: 'br-net__dot', [.text('40')]),
                  ],
                ),
                div(
                  classes: 'br-net__legend',
                  attributes: {'aria-hidden': 'true'},
                  [
                    span([i([]), .text('у нормі')]),
                    span([i([]), .text('потребує уваги')]),
                  ],
                ),
                div(classes: 'br-net__msg', [
                  p(classes: 'br-pop', [
                    strong([.text('06:30 · AI-помічник мережі:')]),
                    .text(' 37 з 40 точок у нормі.'),
                  ]),
                  p(classes: 'br-pop', [
                    span(classes: 'br-mk br-mk--warn', attributes: {'aria-hidden': 'true'}, []),
                    .text('Точка 07 — списання вищі за норму на [40%].'),
                  ]),
                  p(classes: 'br-pop', [
                    span(classes: 'br-mk br-mk--warn', attributes: {'aria-hidden': 'true'}, []),
                    .text('Точка 23 — продажі на [12%] нижчі, ніж зазвичай у четвер.'),
                  ]),
                  p(classes: 'br-pop', [
                    span(classes: 'br-mk br-mk--warn', attributes: {'aria-hidden': 'true'}, []),
                    .text('Точка 31 — закінчується борошно, замовлення постачальнику готове.'),
                  ]),
                ]),
              ]),
            ]),
          if (showFactory)
            div(classes: 'br-recog__panel', [
              div(classes: 'br-story', [
                div(classes: 'br-story__group', [
                  p(classes: 'br-story__k', [.text('Зараз')]),
                  ul([
                    li([
                      .text(
                        'Замовлення від дилерів приходять поштою, у Viber і PDF — менеджери передруковують їх в облікову систему.',
                      ),
                    ]),
                    li([.text('Як переналагодити лінію чи що робити з браком, знає тільки головний інженер.')]),
                  ]),
                ]),
                div(classes: 'br-story__group br-story__group--ai', [
                  p(classes: 'br-story__k br-story__k--ai', [.text('З AI-помічником')]),
                  ul([
                    li([
                      .text('Замовлення самі потрапляють в облікову систему, менеджер лише перевіряє й підтверджує.'),
                    ]),
                    li([.text('Новий працівник питає в Telegram і отримує відповідь із ваших інструкцій.')]),
                  ]),
                ]),
                p(classes: 'br-story__win', [
                  .text('Менеджери працюють з клієнтами, а не з передруком. Новачки швидше виходять на результат.'),
                ]),
              ]),
              div(classes: 'br-viz', [
                div(classes: 'br-viz__top', [
                  p(classes: 'br-viz__title', [.text('Шлях замовлення')]),
                  span(classes: 'br-status br-status--demo', [
                    span(classes: 'br-status__dot', attributes: {'aria-hidden': 'true'}, []),
                    .text('демо'),
                  ]),
                ]),
                ol(
                  classes: 'br-pipe__sts',
                  styles: Styles(raw: {'margin': '0', 'padding': '0', 'list-style': 'none'}),
                  [
                    li(classes: 'br-pipe__st', [
                      b([.text('Замовлення приходить')]),
                      span([.text('пошта, Viber, PDF')]),
                    ]),
                    li(classes: 'br-pipe__st', [
                      b([.text('AI читає й розбирає')]),
                      span([.text('товар, кількість, адреса')]),
                    ]),
                    li(classes: 'br-pipe__st', [
                      b([.text('Потрапляє в облікову систему')]),
                      span([.text('без передруку')]),
                    ]),
                    li(classes: 'br-pipe__st', [
                      b([.text('Менеджер перевіряє')]),
                      span([.text('один клік')]),
                    ]),
                  ],
                ),
                div(
                  classes: 'br-pipe__track',
                  attributes: {'aria-hidden': 'true'},
                  [
                    span(classes: 'br-pipe__doc', [.text('Замовлення №2417 · 3 позиції')]),
                  ],
                ),
                div(classes: 'br-pipe__cmp', [
                  div(classes: 'br-bar', [
                    span([.text('Вручну')]),
                    span(classes: 'br-bar__track', [
                      span(
                        classes: 'br-bar__fill',
                        styles: Styles(raw: {'width': '100%'}),
                        [],
                      ),
                    ]),
                    span([.text('[12 хв]')]),
                  ]),
                  div(classes: 'br-bar br-bar--now', [
                    span([.text('З AI')]),
                    span(classes: 'br-bar__track', [
                      span(
                        classes: 'br-bar__fill',
                        styles: Styles(raw: {'width': '6%'}),
                        [],
                      ),
                    ]),
                    span([.text('[40 с]')]),
                  ]),
                ]),
              ]),
            ]),
          if (showShop)
            div(classes: 'br-recog__panel', [
              div(classes: 'br-story', [
                div(classes: 'br-story__group', [
                  p(classes: 'br-story__k', [.text('Зараз')]),
                  ul([
                    li([
                      .text(
                        'Покупці питають про розмір, наявність і доставку — менеджер відповідає по черзі, а вночі ніхто.',
                      ),
                    ]),
                    li([.text('Половина діалогів — однакові питання.')]),
                  ]),
                ]),
                div(classes: 'br-story__group br-story__group--ai', [
                  p(classes: 'br-story__k br-story__k--ai', [.text('З AI-помічником')]),
                  ul([
                    li([.text('AI-консультант підбирає розмір, перевіряє наявність і оформлює замовлення.')]),
                    li([.text('Складні випадки передає менеджеру разом з усією історією розмови.')]),
                  ]),
                ]),
                p(classes: 'br-story__win', [.text('Покупець отримує відповідь за секунди — і не йде до конкурента.')]),
              ]),
              div(classes: 'br-viz', [
                div(classes: 'br-viz__top', [
                  p(classes: 'br-viz__title', [.text('AI-консультант магазину')]),
                  span(classes: 'br-status br-status--demo', [
                    span(classes: 'br-status__dot', attributes: {'aria-hidden': 'true'}, []),
                    .text('демо'),
                  ]),
                ]),
                div(classes: 'br-shopMini', [
                  div(classes: 'br-msg br-msg--user br-pop', styles: Styles(raw: {'animation-delay': '.3s'}), [
                    .text('Зріст 172, яке пальто брати — M чи L?'),
                  ]),
                  div(classes: 'br-msg br-msg--bot br-pop', styles: Styles(raw: {'animation-delay': '1s'}), [
                    .text('Беріть M: ця модель великомірить. Є в бежевому й чорному — показати обидва?'),
                  ]),
                  div(classes: 'br-msg br-msg--user br-pop', styles: Styles(raw: {'animation-delay': '1.8s'}), [
                    .text('Так, і скільки доставка до Львова?'),
                  ]),
                  div(classes: 'br-msg br-msg--bot br-pop', styles: Styles(raw: {'animation-delay': '2.5s'}), [
                    .text('Доставка завтра, [безкоштовно від 3 000 ₴]. Ось обидва кольори ↓'),
                  ]),
                ]),
                a(href: '#demo', classes: 'br-btn br-btn--primary', styles: Styles(raw: {'align-self': 'flex-start'}), [
                  .text('Спробувати живе демо '),
                  span(classes: 'br-btn__arrow', attributes: {'aria-hidden': 'true'}, [.text('↓')]),
                ]),
              ]),
            ]),
        ],
      ),
    ]);
  }
}
