import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// Головна сторінка. Поки що заглушка: блоки з полотна (Prosto.dc.html)
/// з’являться на кроці 3.
class Home extends StatelessComponent {
  const Home({super.key});

  @override
  Component build(BuildContext context) {
    return main_([
      h1([.text('byruban.com')]),
      p([.text('Нова версія сайту в розробці.')]),
    ]);
  }
}
