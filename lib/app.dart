import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import 'pages/home.dart';

/// Корінь сайту. Сторінки збираються в статичний HTML.
/// Англійська версія з’явиться окремим маршрутом `/en`.
class App extends StatelessComponent {
  const App({super.key});

  @override
  Component build(BuildContext context) {
    return Router(routes: [
      Route(path: '/', title: 'byruban.com', builder: (context, state) => const Home()),
    ]);
  }
}
