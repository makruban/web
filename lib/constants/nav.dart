/// Навігація сайту: 12 блоків сторінки зібрано в 5 розділів.
/// Ті самі розділи — у шапці на компʼютері, у мобільному меню й у підвалі.
class NavSection {
  const NavSection({
    required this.key,
    required this.label,
    required this.short,
    required this.hint,
    required this.anchor,
    required this.blocks,
  });

  /// Ключ розділу (для підсвітки поточного).
  final String key;

  /// Повна назва — мобільне меню й підвал.
  final String label;

  /// Коротка назва — шапка на компʼютері.
  final String short;

  /// Що всередині — підпис у мобільному меню.
  final String hint;

  /// Куди веде посилання (id першого блоку розділу).
  final String anchor;

  /// id блоків сторінки, що належать розділу.
  final List<String> blocks;

  /// Посилання працює і з головної, і з інших сторінок сайту.
  String get href => '/#$anchor';
}

const navSections = [
  NavSection(
    key: 'time',
    label: 'Що забирає ваш час',
    short: 'Ваш час',
    hint: 'День власника і калькулятор',
    anchor: 'day',
    blocks: ['day', 'why', 'calc'],
  ),
  NavSection(
    key: 'examples',
    label: 'Приклади',
    short: 'Приклади',
    hint: 'Впізнайте свій бізнес і демо',
    anchor: 'examples',
    blocks: ['examples', 'demo'],
  ),
  NavSection(
    key: 'how',
    label: 'Як ми працюємо',
    short: 'Як працюємо',
    hint: 'Чотири кроки і без ризику',
    anchor: 'who',
    blocks: ['who', 'process', 'trust'],
  ),
  NavSection(
    key: 'about',
    label: 'Про мене',
    short: 'Про мене',
    hint: 'Хто буде поруч з вашим бізнесом',
    anchor: 'about',
    blocks: ['about'],
  ),
  NavSection(
    key: 'faq',
    label: 'Питання',
    short: 'Питання',
    hint: 'Що зазвичай питають власники',
    anchor: 'faq',
    blocks: ['faq'],
  ),
];

/// Куди веде кнопка «Напишіть мені»: блок «Розмова» з формою.
const contactHref = '/#contact';

/// Політика конфіденційності byruban.com.
/// Адресу /privacy.html лишаємо за застосунком TripWise.
const privacyHref = '/polityka/';
