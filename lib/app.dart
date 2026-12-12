import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import 'constants/fonts.dart';
import 'constants/theme.dart';
import 'pages/home.dart';

/// Корінь сайту. Сторінки збираються в статичний HTML.
/// Англійська версія з’явиться окремим маршрутом `/en`.
class App extends StatelessComponent {
  const App({super.key});

  @override
  Component build(BuildContext context) {
    return .fragment([
      // Атрибути на <html>: тема за замовчуванням і вибрана шрифтова пара.
      Document.html(attributes: {'data-theme': defaultTheme, 'data-fonts': fontPair.id}),
      Router(
        routes: [
          Route(
            path: '/',
            title: '[Ім\'я Прізвище] — AI для вашого бізнесу',
            builder: (context, state) => const Home(),
          ),
        ],
      ),
    ]);
  }
}
