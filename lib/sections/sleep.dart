import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/sleep_block.dart';

/// «Поки ви спали»: чат AI-помічника, що відповідає клієнтам уночі.
/// Тимчасово винесений з колишніх вкладок «Впізнайте свій бізнес»;
/// переробимо окремим кроком (рамка телефона, плитки «що сталося»).
class SleepSection extends StatelessComponent {
  const SleepSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'sleep', classes: 'br-sec', [
      div(classes: 'br-wrap', [
        div(classes: 'br-head br-reveal', [
          p(classes: 'br-label', [.text('Демо-сценарій')]),
          h2(classes: 'br-h2', [.text('Поки ви спали')]),
        ]),
        div(classes: 'sl-center', [const SleepBlock()]),
      ]),
    ]);
  }
}
