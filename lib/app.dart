import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import 'constants/theme.dart';
import 'pages/home.dart';
import 'pages/privacy.dart';

/// Корінь сайту. Сторінки збираються в статичний HTML.
/// Англійська версія з’явиться окремим маршрутом `/en`.
class App extends StatelessComponent {
  const App({super.key});

  @override
  Component build(BuildContext context) {
    return .fragment([
      // Атрибут на <html>: тема за замовчуванням.
      Document.html(attributes: {'data-theme': defaultTheme}),
      Router(
        routes: [
          Route(
            path: '/',
            title: '[Ім\'я Прізвище] — AI для вашого бізнесу',
            builder: (context, state) => const Home(),
          ),
          Route(
            path: '/polityka',
            title: 'Політика конфіденційності — byruban.com',
            builder: (context, state) => const PrivacyPage(),
          ),
        ],
      ),
    ]);
  }
}
