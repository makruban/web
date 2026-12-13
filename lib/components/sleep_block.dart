import 'package:jaspr/jaspr.dart';

import 'sleep_chat.dart';

/// Клієнтська обгортка для «Поки ви спали», щоб чат стояв у статичній частині сторінки.
@client
class SleepBlock extends StatelessComponent {
  const SleepBlock({super.key});

  @override
  Component build(BuildContext context) => const SleepChat();
}
