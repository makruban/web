import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../sections/site_footer.dart';
import '../sections/site_header.dart';

/// Політика конфіденційності byruban.com — заготовка.
/// Текст пише власник (див. TODO.md). Адреса /privacy.html лишається за застосунком TripWise.
class PrivacyPage extends StatelessComponent {
  const PrivacyPage({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'br-page', [
      a(href: '#main', classes: 'br-skip', [.text('Перейти до змісту')]),
      const SiteHeader(),
      main_(id: 'main', classes: 'br-sec br-doc', [
        div(classes: 'br-wrap', [
          h1(classes: 'br-h2', [.text('Політика конфіденційності')]),
          p(classes: 'br-p', [.text('Оновлено: [дата]')]),
          h2(classes: 'br-h3', [.text('Які дані збирає сайт')]),
          p(classes: 'br-p', [.text('[Що збирає форма запису: імʼя, контакт, опис задачі. Чи є аналітика.]')]),
          h2(classes: 'br-h3', [.text('Навіщо')]),
          p(classes: 'br-p', [.text('[Для чого використовуються дані.]')]),
          h2(classes: 'br-h3', [.text('Де зберігаються і скільки')]),
          p(classes: 'br-p', [.text('[Куди приходять заявки і скільки вони зберігаються.]')]),
          h2(classes: 'br-h3', [.text('Як видалити свої дані')]),
          p(classes: 'br-p', [.text('[Куди написати: email.]')]),
          p(classes: 'br-p', [a(href: '/', [.text('← На головну')])]),
        ]),
      ]),
      const SiteFooter(),
    ]);
  }
}
