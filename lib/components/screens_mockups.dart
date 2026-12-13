import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// Макети екранів для галереї «Різні бізнеси, однакова рутина».
///
/// Усе намальовано версткою (HTML і CSS), а не картинками: текст живий,
/// читається екранними читачами й масштабується. Дані вигадані — це ілюстрації.
/// Жодних логотипів і впізнаваних інтерфейсів реальних програм:
/// нейтральний чат, нейтральна CRM, нейтральна облікова програма «Облік».
///
/// Класи:
/// - `mk-live` — головний елемент, який «оживає» один раз (див. web/styles/screens.css);
/// - `mk-aux` — другорядне: на вузькій картці галереї ховається, лишається головне;
/// - `mk-aux2` — ховається ще й у вузькому повноекранному перегляді (зайві стовпці таблиць).

/// Тип пристрою, у рамці якого показано макет.
enum ScreenKind { phone, desktop, tablet }

/// Один макет галереї.
class ScreenItem {
  const ScreenItem({
    required this.id,
    required this.kind,
    required this.title,
    required this.note,
    required this.about,
    required this.tags,
  });

  final String id;
  final ScreenKind kind;
  final String title;

  /// Підпис під макетом у галереї.
  final String note;

  /// «Що тут відбувається» — у повноекранному перегляді.
  final String about;

  /// До яких фільтрів належить: one, many, prod, online, services.
  final List<String> tags;
}

const _all = ['one', 'many', 'prod', 'online', 'services'];

/// Порядок у сітці: телефони й широкі вікна чергуються, щоб на десктопі не було дірок.
const screenItems = [
  ScreenItem(
    id: 'chat',
    kind: ScreenKind.phone,
    title: 'Чат з покупцем о 23:40',
    note: 'Помічник відповідає вночі, а складні питання передає вам зранку.',
    about:
        'Покупець пише пізно ввечері, коли вже ніхто не відповідає. Помічник знає ваш асортимент і залишки, тому відповідає одразу й пропонує відкласти річ. Складне питання він лишає вам на ранок.',
    tags: ['one', 'online'],
  ),
  ScreenItem(
    id: 'crm',
    kind: ScreenKind.desktop,
    title: 'CRM: угода після дзвінка',
    note: 'Після дзвінка картка клієнта вже заповнена: підсумок, наступний крок, новий етап.',
    about:
        'Менеджер поговорив з клієнтом, а помічник уже записав у картку головне з розмови, поставив наступний крок із часом і перевів угоду на новий етап. Нічого не треба передруковувати з блокнота.',
    tags: ['services', 'online', 'prod'],
  ),
  ScreenItem(
    id: 'ledger',
    kind: ScreenKind.desktop,
    title: 'Облік: накладна, складена з фото',
    note: 'Фото паперової накладної стає документом в обліку. Сумнівне помічник позначає.',
    about:
        'Постачальник привіз паперову накладну. Ви її фотографуєте, і помічник складає з фото документ в обліку. Те, у чому він не впевнений, підсвічує, щоб ви перевірили до проведення.',
    tags: ['one', 'many', 'prod', 'online'],
  ),
  ScreenItem(
    id: 'report',
    kind: ScreenKind.phone,
    title: 'Ранковий звіт власнику',
    note: 'Зранку одне коротке повідомлення: що сталося за ніч і що чекає на вас.',
    about:
        'Щоранку помічник збирає дані з ваших програм і пише одне повідомлення: що сталося за ніч, скільки продали, що чекає на ваше рішення. Подробиці відкриваєте, лише коли щось не так.',
    tags: _all,
  ),
  ScreenItem(
    id: 'wholesale',
    kind: ScreenKind.phone,
    title: 'Застосунок для оптових клієнтів',
    note: 'Клієнт повторює звичне замовлення одним дотиком, а помічник підказує, що той міг забути.',
    about:
        'Постійні клієнти замовляють самі в застосунку, а не дзвонять менеджеру. Помічник пам\'ятає їхні звичні замовлення й підказує те, що вони брали минулого разу.',
    tags: ['prod', 'many'],
  ),
  ScreenItem(
    id: 'network',
    kind: ScreenKind.desktop,
    title: 'Панель мережі: 40 точок',
    note: 'Усі точки на одному екрані. Помічник показує, де проблема, і радить, що змінити.',
    about:
        'Помічник щодня дивиться на продажі й списання кожної точки. Якщо щось іде не так кілька днів поспіль, він показує це й пропонує, що змінити. Рішення лишається за вами.',
    tags: ['many'],
  ),
  ScreenItem(
    id: 'dealers',
    kind: ScreenKind.desktop,
    title: 'Виробництво: замовлення від дилерів',
    note: 'Замовлення, що прийшли за ніч, уже в обліку. Вам лишається перевірити одне.',
    about:
        'Дилери надсилають замовлення хто як звик: у чат, поштою, фото списку. Помічник уносить їх в облік сам, а незрозуміле, як-от невідомий артикул, лишає на вашу перевірку.',
    tags: ['prod'],
  ),
  ScreenItem(
    id: 'invoice',
    kind: ScreenKind.phone,
    title: 'Накладна на телефоні отримувача',
    note: 'Отримувач підписує накладну на місці, а ви бачите, хто з рейсу вже підписав.',
    about:
        'Водій привозить товар, і отримувач підписує накладну електронним підписом просто на телефоні. Ви бачите, які точки рейсу вже підписали, а паперові накладні не губляться.',
    tags: ['prod', 'many'],
  ),
  ScreenItem(
    id: 'bookings',
    kind: ScreenKind.tablet,
    title: 'Записи клієнтів',
    note: 'Клієнти самі переносять запис, а нагадування на завтра йдуть без вас.',
    about:
        'Клієнт пише, що не встигає, і обирає інший час. Помічник одразу змінює розклад і позначає, що саме змінилося. Увечері він сам нагадує всім, хто записаний на завтра.',
    tags: ['services'],
  ),
];

/// Макет за id — у рамці свого пристрою.
Component screenMockup(ScreenItem item) => switch (item.id) {
  'chat' => _chat(),
  'report' => _report(),
  'wholesale' => _wholesale(),
  'invoice' => _invoice(),
  'crm' => _crm(),
  'ledger' => _ledger(),
  'network' => _network(),
  'dealers' => _dealers(),
  'bookings' => _bookings(),
  _ => div([]),
};

// ───────────────────────── допоміжне ─────────────────────────

Component _d(String cls, List<Component> children, {Map<String, String>? attrs, Styles? styles}) =>
    div(classes: cls, attributes: attrs, styles: styles, children);

Component _t(String cls, String text, {Map<String, String>? attrs}) =>
    span(classes: cls, attributes: attrs, [.text(text)]);

/// Кнопка-намальована: це частина ілюстрації, тому не фокусується і не натискається.
Component _fb(String text, {bool primary = false, String extra = ''}) =>
    _t('mk-fbtn${primary ? ' mk-fbtn--primary' : ''}${extra.isEmpty ? '' : ' $extra'}', text);

Component _ico(String key, {String size = '18'}) => Component.element(
  tag: 'svg',
  classes: 'mk-ico',
  attributes: {
    'viewBox': '0 0 24 24',
    'width': size,
    'height': size,
    'fill': 'none',
    'stroke': 'currentColor',
    'stroke-width': '1.7',
    'stroke-linecap': 'round',
    'stroke-linejoin': 'round',
    'aria-hidden': 'true',
    'focusable': 'false',
  },
  children: [RawText(_icons[key] ?? '')],
);

const _icons = {
  'jacket':
      '<path d="M9 3.5 12 6l3-2.5 4.5 2 1.5 6-3 1v8h-12v-8l-3-1 1.5-6z"/><path d="M12 6v14.5M9 3.5 8 8m7-4.5L16 8"/>',
  'home': '<path d="M4 11 12 4l8 7v9H4z"/><path d="M9.5 20v-5h5v5"/>',
  'list': '<path d="M8 7h12M8 12h12M8 17h12M4 7h.01M4 12h.01M4 17h.01"/>',
  'doc': '<path d="M7 3.5h7l4 4v13H7z"/><path d="M14 3.5v4h4M9.5 12h6M9.5 15.5h6"/>',
  'check': '<path d="m5 12.5 4.5 4.5L19 7.5"/>',
  'spark': '<path d="M12 3.5v4M12 16.5v4M3.5 12h4M16.5 12h4M6 6l2.5 2.5M15.5 15.5 18 18M6 18l2.5-2.5M15.5 8.5 18 6"/>',
  'pen': '<path d="m4 20 1-4L16 5l3 3L8 19z"/><path d="m14 7 3 3"/>',
  'camera': '<path d="M4 7.5h3.5L9 5h6l1.5 2.5H20v11H4z"/><circle cx="12" cy="13" r="3.5"/>',
  'bell': '<path d="M6 16.5V11a6 6 0 0 1 12 0v5.5l1.5 2h-15z"/><path d="M10 20.5h4"/>',
  'phone':
      '<path d="M5 4h3.5l1.5 4-2 1.5a11 11 0 0 0 6.5 6.5l1.5-2 4 1.5V19a1.5 1.5 0 0 1-1.5 1.5A16 16 0 0 1 3.5 5.5 1.5 1.5 0 0 1 5 4Z"/>',
};

/// Рамка телефона 300 × 620 без бренду.
Component _phone(String time, List<Component> screen) => _d('mk-phone', [
  _d('mk-phone__screen', [
    _d('mk-status', [
      _t('mk-status__time', time),
      span(
        classes: 'mk-status__ic',
        attributes: {'aria-hidden': 'true'},
        [
          i([]),
          i([]),
          i([]),
        ],
      ),
    ]),
    ...screen,
  ]),
]);

/// Вікно браузера з нейтральною адресою.
Component _window(String address, List<Component> app, {String cls = ''}) => _d('mk-win${cls.isEmpty ? '' : ' $cls'}', [
  _d('mk-win__bar', [
    span(classes: 'mk-win__dots', attributes: {'aria-hidden': 'true'}, [i([]), i([]), i([])]),
    _t('mk-win__addr', address),
  ]),
  _d('mk-win__app', app),
]);

/// Рамка планшета 760 × 540.
Component _tablet(List<Component> screen) => _d('mk-tab', [
  _d('mk-tab__screen', screen),
]);

Component _chatHead(String name, String meta) => _d('mk-chead', [
  _t('mk-chead__ava', 'AI', attrs: {'aria-hidden': 'true'}),
  _d('mk-chead__who', [_t('mk-chead__name', name), _t('mk-chead__meta', meta)]),
]);

// ───────────────────────── 1. Чат з покупцем ─────────────────────────

Component _chat() => _phone('23:40', [
  _chatHead('Помічник магазину', 'відповідає одразу'),
  _d('mk-log', [
    _t('mk-day', 'Сьогодні'),
    _d('mk-bub mk-bub--out', [
      _t('br-sr', 'Покупець: '),
      .text('Є куртка в розмірі M?'),
      _t('mk-time', '23:40'),
    ]),
    _d('mk-slot', [
      span(classes: 'mk-typing mk-live-typing', attributes: {'aria-hidden': 'true'}, [i([]), i([]), i([])]),
      _d('mk-bub mk-bub--ai mk-live', [
        _t('br-sr', 'AI-помічник: '),
        .text('Так, M є в чорному й оливковому. Зріст і обхват грудей підкажете? Підберу точніше'),
        _t('mk-time', '23:40'),
      ]),
    ]),
    _d('mk-prod mk-live mk-live--2', [
      _d('mk-prod__img', [_ico('jacket', size: '34')]),
      _d('mk-prod__body', [
        _t('mk-prod__name', 'Куртка демісезонна'),
        _t('mk-prod__meta', 'Розмір M · чорна, оливкова'),
        _fb('Відкласти', primary: true),
      ]),
    ]),
  ]),
  _d('mk-input', [
    _t('mk-input__ph', 'Повідомлення'),
    _t('mk-input__send', '↑', attrs: {'aria-hidden': 'true'}),
  ]),
]);

// ───────────────────────── 2. Ранковий звіт ─────────────────────────

Component _report() => _phone('07:30', [
  _chatHead('AI-помічник', 'ранковий звіт'),
  _d('mk-log', [
    _t('mk-day', 'Сьогодні'),
    _d('mk-slot', [
      span(classes: 'mk-typing mk-live-typing', attributes: {'aria-hidden': 'true'}, [i([]), i([]), i([])]),
      _d('mk-bub mk-bub--ai mk-bub--wide mk-live', [
        p(classes: 'mk-rep__hi', [.text('Доброго ранку! За ніч:')]),
        ul(classes: 'mk-rep__list', [
          li([
            _t('mk-mark', '', attrs: {'aria-hidden': 'true'}),
            .text('14 відповідей'),
          ]),
          li([
            _t('mk-mark', '', attrs: {'aria-hidden': 'true'}),
            .text('3 замовлення'),
          ]),
          li([
            _t('mk-mark mk-mark--warn', '', attrs: {'aria-hidden': 'true'}),
            .text('1 питання чекає на вас'),
          ]),
        ]),
        p(classes: 'mk-rep__money', [
          .text('Вчора виторг '),
          b([.text('18 400 ₴')]),
          .text(', '),
          span(classes: 'mk-up', [.text('на 9% більше')]),
          .text(' за звичайний вівторок'),
        ]),
        _t('mk-time', '07:30'),
      ]),
    ]),
    _d('mk-acts mk-live mk-live--2', [_fb('Деталі'), _fb('Відповісти', primary: true)]),
  ]),
  _d('mk-input', [
    _t('mk-input__ph', 'Повідомлення'),
    _t('mk-input__send', '↑', attrs: {'aria-hidden': 'true'}),
  ]),
]);

// ───────────────────────── 3. Застосунок для оптових клієнтів ─────────────────────────

Component _wholesale() => _phone('08:05', [
  _d('mk-apphead', [_t('mk-apphead__k', 'Замовлення'), _t('mk-apphead__t', 'Доброго ранку!')]),
  _d('mk-wh', [
    _d('mk-wh__card', [
      _t('mk-wh__k', 'Ваше звичне замовлення'),
      _t('mk-wh__sum', '9 позицій · 4 860 ₴'),
      ul(classes: 'mk-wh__list', [
        li([.text('Хліб пшеничний')]),
        li([.text('Багет')]),
        li([.text('Булочка з маком')]),
        li(classes: 'mk-wh__more', [.text('і ще 6 позицій')]),
      ]),
      _fb('Повторити', primary: true, extra: 'mk-fbtn--big'),
    ]),
    _d('mk-hint mk-live', [
      _d('mk-hint__k', [_ico('spark', size: '16'), .text('Підказка AI')]),
      p(classes: 'mk-hint__t', [.text('Минулого разу ви добирали круасани — додати?')]),
      _d('mk-acts', [_fb('Додати', primary: true), _fb('Ні, дякую')]),
    ]),
  ]),
  _tabbar(['Головна', 'Замовлення', 'Документи'], 1),
]);

Component _tabbar(List<String> labels, int active) => _d('mk-tabbar', [
  for (var k = 0; k < labels.length; k++)
    _d('mk-tabbar__it${k == active ? ' is-on' : ''}', [
      _ico(['home', 'list', 'doc'][k % 3], size: '20'),
      _t('mk-tabbar__l', labels[k]),
    ]),
]);

// ───────────────────────── 4. Накладна на телефоні отримувача ─────────────────────────

Component _invoice() => _phone('09:20', [
  _d('mk-apphead', [_t('mk-apphead__k', 'Документи'), _t('mk-apphead__t', 'Нова накладна')]),
  _d('mk-inv', [
    _d('mk-inv__doc', [
      _d('mk-inv__ic', [_ico('doc', size: '22')]),
      _d('mk-inv__body', [
        _t('mk-inv__k', 'Видаткова накладна № 147'),
        _t('mk-inv__sum', '5 позицій · 4 041 ₴'),
        _t('mk-inv__from', 'Від постачальника, рейс сьогодні'),
      ]),
    ]),
    _fb('Підписати КЕП', primary: true, extra: 'mk-fbtn--big'),
    _d('mk-route', [
      _d('mk-route__st', [
        span(classes: 'mk-swap', [
          _t('mk-swap__a mk-live-out', 'Підписано 1 з 3 точок рейсу', attrs: {'aria-hidden': 'true'}),
          _t('mk-swap__b mk-live', 'Підписано 2 з 3 точок рейсу'),
        ]),
      ]),
      ol(classes: 'mk-route__list', [
        li(classes: 'is-done', [
          _t('mk-route__dot', '', attrs: {'aria-hidden': 'true'}),
          .text('Точка 1 · підписано'),
        ]),
        li(classes: 'is-done mk-route__live', [
          _t('mk-route__dot mk-live mk-live--pop', '', attrs: {'aria-hidden': 'true'}),
          .text('Точка 2 · підписано'),
        ]),
        li([
          _t('mk-route__dot', '', attrs: {'aria-hidden': 'true'}),
          .text('Точка 3 · чекає'),
        ]),
      ]),
    ]),
  ]),
  _tabbar(['Головна', 'Рейси', 'Документи'], 2),
]);

// ───────────────────────── 5. CRM ─────────────────────────

Component _crm() => _window('crm.вашакомпанія.ua', [
  _d('mk-crm', [
    _d('mk-crm__list mk-aux', [
      _d('mk-crm__lh', [_t('mk-h', 'Угоди'), _t('mk-muted', '12 активних')]),
      for (final (name, what, stage, on) in const [
        ('Олена К.', 'Дизайн кухні', 'Пропозиція', true),
        ('Студія «Лінія»', 'Обслуговування', 'Переговори', false),
        ('Ігор П.', 'Консультація', 'Новий', false),
        ('Марта Д.', 'Ремонт ванної', 'Оплата', false),
        ('Андрій С.', 'Шафа-купе', 'Переговори', false),
      ])
        _d('mk-crm__row${on ? ' is-on' : ''}', [
          _t('mk-crm__name', name),
          _t('mk-muted', what),
          _t('mk-pill', stage),
        ]),
    ]),
    _d('mk-crm__card', [
      _d('mk-crm__head', [
        _d('mk-crm__who', [_t('mk-crm__big', 'Олена К. · Дизайн кухні'), _t('mk-muted', 'Дзвінок завершено о 14:12')]),
        _d('mk-crm__call mk-aux', [_ico('phone', size: '16'), .text('7 хв 40 с')]),
      ]),
      _d('mk-stages', [
        _t('mk-stage is-past', 'Новий'),
        span(classes: 'mk-stage is-past', [
          span(classes: 'mk-stage__hl mk-live-out', attributes: {'aria-hidden': 'true'}, []),
          .text('Переговори'),
        ]),
        span(classes: 'mk-stage is-cur', [
          span(classes: 'mk-stage__hl mk-live', attributes: {'aria-hidden': 'true'}, []),
          _t('br-sr', 'Поточний етап: '),
          .text('Пропозиція'),
        ]),
        _t('mk-stage', 'Оплата'),
      ]),
      _d('mk-ai mk-live mk-live--flash', [
        _d('mk-ai__k', [_ico('spark', size: '16'), .text('AI-підсумок дзвінка')]),
        ul(classes: 'mk-ai__list', [
          li([.text('Хоче кухню до кінця місяця, світлі фасади.')]),
          li([.text('Бюджет назве після першого варіанта.')]),
          li([.text('Просила два варіанти: з островом і без.')]),
        ]),
        _d('mk-ai__next', [
          _t('mk-ai__nk', 'Наступний крок:'),
          .text(' надіслати пропозицію до 16:00'),
        ]),
        _d('mk-ai__chg', [
          _ico('check', size: '16'),
          .text('Етап змінено: Переговори → Пропозиція'),
        ]),
      ]),
      _d('mk-crm__fields mk-aux', [
        _d('mk-kv', [_t('mk-muted', 'Джерело'), _t('', 'Заявка з сайту')]),
        _d('mk-kv', [_t('mk-muted', 'Відповідальна'), _t('', 'Ірина')]),
        _d('mk-kv', [_t('mk-muted', 'Задача'), _t('', 'Пропозиція · сьогодні 16:00')]),
      ]),
    ]),
  ]),
]);

// ───────────────────────── 6. Облік ─────────────────────────

Component _ledger() => _window('облік.вашакомпанія.ua', cls: 'mk-win--grey', [
  _d('mk-led', [
    _d('mk-led__top mk-aux', [
      _t('mk-led__brand', 'Облік'),
      _t('mk-led__menu is-on', 'Документи'),
      _t('mk-led__menu', 'Довідники'),
      _t('mk-led__menu mk-aux2', 'Склад'),
      _t('mk-led__menu mk-aux2', 'Звіти'),
    ]),
    _d('mk-led__doc', [
      _d('mk-led__title', [
        _t('mk-h', 'Прибуткова накладна № 312'),
        _t('mk-pill', 'чернетка'),
        _t('mk-muted mk-aux', 'складено з фото'),
      ]),
      _d('mk-led__body', [
        _d('mk-led__main', [
          _d('mk-led__fields mk-aux', [
            _d('mk-kv', [_t('mk-muted', 'Постачальник'), _t('mk-led__in', 'ТОВ «Борошно-Опт»')]),
            _d('mk-kv', [_t('mk-muted', 'Склад'), _t('mk-led__in', 'Основний')]),
            _d('mk-kv', [_t('mk-muted', 'Дата'), _t('mk-led__in', '12.12')]),
          ]),
          table(classes: 'mk-tbl', [
            thead([
              tr([
                th(classes: 'mk-aux2', [.text('№')]),
                th([.text('Товар')]),
                th(classes: 'mk-num', [.text('К-сть')]),
                th(classes: 'mk-num mk-aux2', [.text('Ціна')]),
                th(classes: 'mk-num', [.text('Сума')]),
              ]),
            ]),
            tbody([
              for (final (n, name, qty, price, sum, warn) in const [
                ('1', 'Борошно пшеничне, 50 кг', '10', '820,00', '8 200,00', false),
                ('2', 'Цукор, 50 кг', '4', '1 450,00', '5 800,00', false),
                ('3', 'Олія соняшникова, 5 л', '6', '310,00', '1 860,00', false),
                ('4', 'Дріжджі пресовані, 1 кг', '12', '95,00', '1 140,00', true),
                ('5', 'Сіль, 25 кг', '2', '260,00', '520,00', false),
              ])
                tr(classes: warn ? 'mk-warnrow' : 'mk-aux', [
                  td(classes: 'mk-aux2', [.text(n)]),
                  td([
                    .text(name),
                    if (warn)
                      span(classes: 'mk-warnnote mk-live', [
                        span(classes: 'mk-warnnote__ic', attributes: {'aria-hidden': 'true'}, [.text('!')]),
                        .text('AI не впевнений: перевірте кількість'),
                      ]),
                  ]),
                  td(classes: 'mk-num', [
                    if (warn) span(classes: 'mk-warnqty mk-live--flash', [.text(qty)]) else .text(qty),
                  ]),
                  td(classes: 'mk-num mk-aux2', [.text(price)]),
                  td(classes: 'mk-num', [.text(sum)]),
                ]),
            ]),
          ]),
          _d('mk-led__foot', [
            _t('mk-led__total mk-aux', 'Разом: 17 520,00 ₴'),
            _d('mk-acts', [_fb('Зберегти'), _fb('Провести', primary: true)]),
          ]),
        ]),
        _d('mk-photo', [
          _d('mk-photo__paper', [
            span(
              classes: 'mk-photo__lines',
              attributes: {'aria-hidden': 'true'},
              [
                for (var k = 0; k < 7; k++) i([]),
              ],
            ),
          ]),
          _d('mk-photo__cap', [_ico('camera', size: '14'), .text('Фото накладної')]),
        ]),
      ]),
    ]),
  ]),
]);

// ───────────────────────── 7. Панель мережі ─────────────────────────

const _alertPoints = {7, 18, 33};

Component _network() => _window('мережа.вашакомпанія.ua', [
  _d('mk-net', [
    _d('mk-net__head', [
      _d('', [_t('mk-h', 'Мережа · сьогодні'), _t('mk-muted mk-aux', 'Оновлено о 08:00')]),
      _d('mk-net__sum', [
        _t('mk-badge mk-badge--ok', '37 у нормі'),
        _t('mk-badge mk-badge--alert', '3 потребують уваги'),
      ]),
    ]),
    _d('mk-net__body', [
      _d(
        'mk-net__grid',
        [
          for (var k = 1; k <= 40; k++)
            span(
              classes:
                  'mk-pt${_alertPoints.contains(k) ? ' is-alert mk-live mk-live--pop' : ''}${k == 7 ? ' is-sel' : ''}',
              attributes: {'aria-hidden': 'true'},
              [.text(k.toString().padLeft(2, '0'))],
            ),
        ],
        attrs: {'role': 'img', 'aria-label': '40 точок: 37 у нормі, 3 потребують уваги'},
      ),
      _d('mk-net__card mk-live mk-live--2', [
        _d('mk-net__ck', [_t('mk-badge mk-badge--alert', 'Точка 07'), _t('mk-muted', 'третій день')]),
        p(classes: 'mk-net__ct', [.text('Списання вище норми третій день.')]),
        _d('mk-net__tip', [
          _d('mk-ai__k', [_ico('spark', size: '16'), .text('Порада')]),
          p([.text('−20% випічки до кінця тижня.')]),
        ]),
        _d('mk-acts', [_fb('Застосувати', primary: true), _fb('Пізніше')]),
      ]),
    ]),
  ]),
]);

// ───────────────────────── 8. Замовлення від дилерів ─────────────────────────

Component _dealers() => _window('облік.вашакомпанія.ua', cls: 'mk-win--grey', [
  _d('mk-dl', [
    _d('mk-dl__head', [
      _d('', [_t('mk-h', 'Замовлення від дилерів'), _t('mk-muted mk-aux', 'Ніч з 22:00 до 07:00')]),
      _t('mk-badge mk-badge--ok mk-dl__count', 'Надійшло за ніч: 9'),
    ]),
    table(classes: 'mk-tbl', [
      thead([
        tr([
          th(classes: 'mk-aux2', [.text('№')]),
          th([.text('Дилер')]),
          th(classes: 'mk-aux2', [.text('Звідки')]),
          th(classes: 'mk-num mk-aux2', [.text('Позицій')]),
          th([.text('Статус')]),
        ]),
      ]),
      tbody([
        for (final (n, who, from, items, bad, keep) in const [
          ('Д-412', 'Житомир', 'чат', '14', false, true),
          ('Д-413', 'Рівне', 'пошта', '8', false, false),
          ('Д-414', 'Вінниця', 'фото списку', '21', true, true),
          ('Д-415', 'Луцьк', 'чат', '6', false, true),
          ('Д-416', 'Хмельницький', 'пошта', '11', false, false),
          ('Д-417', 'Тернопіль', 'чат', '9', false, false),
          ('Д-418', 'Черкаси', 'фото списку', '17', false, false),
          ('Д-419', 'Полтава', 'пошта', '5', false, false),
          ('Д-420', 'Суми', 'чат', '12', false, false),
        ])
          tr(classes: bad ? 'mk-flagrow' : (keep ? '' : 'mk-aux'), [
            td(classes: 'mk-aux2', [.text(n)]),
            td([.text('Дилер · $who')]),
            td(classes: 'mk-aux2', [.text(from)]),
            td(classes: 'mk-num mk-aux2', [.text(items)]),
            td([
              if (bad)
                span(classes: 'mk-st mk-st--flag mk-live mk-live--flash', [
                  .text('Невідомий артикул — потрібна ваша перевірка'),
                ])
              else
                span(classes: 'mk-st mk-st--ok', [
                  span(classes: 'mk-st__dot', attributes: {'aria-hidden': 'true'}, []),
                  .text('Внесено в облік'),
                ]),
            ]),
          ]),
      ]),
    ]),
  ]),
]);

// ───────────────────────── 9. Записи клієнтів (планшет) ─────────────────────────

Component _bookings() => _tablet([
  _d('mk-bk', [
    _d('mk-bk__head', [
      _d('', [_t('mk-h', 'Записи на завтра'), _t('mk-muted', 'Четвер · 6 записів')]),
      _d('mk-bk__rem mk-live mk-live--2', [
        _ico('bell', size: '16'),
        .text('Нагадування на завтра надіслано: 11'),
      ]),
    ]),
    _d('mk-bk__day', [
      for (final (time, what, who, moved) in const [
        ('09:00', 'Консультація', 'Марина Л.', ''),
        ('10:30', 'Процедура', 'Оксана Д.', ''),
        ('12:00', 'Консультація', 'Андрій В.', ''),
        ('14:00', 'Процедура', 'Ірина С.', ''),
        ('16:30', 'Консультація', 'Тарас М.', '16:30'),
        ('18:00', 'Процедура', 'Ольга Н.', '18:00'),
      ])
        _d('mk-bk__row${moved.isEmpty ? ' mk-aux' : ' is-moved'}', [
          _t('mk-bk__time', time),
          _d('mk-bk__slot${moved.isEmpty ? '' : ' mk-live mk-live--slide'}', [
            _d('mk-bk__what', [_t('mk-bk__name', what), _t('mk-muted', who)]),
            if (moved.isNotEmpty) _t('mk-badge mk-badge--alert', 'Перенесено AI: клієнт обрав $moved'),
          ]),
        ]),
    ]),
  ]),
]);
