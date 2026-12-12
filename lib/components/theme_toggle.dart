import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:universal_web/web.dart' as web;

import '../constants/theme.dart';

/// Перемикач темної та світлої теми. Справжня кнопка з aria-pressed;
/// вибір зберігається в localStorage.
@client
class ThemeToggle extends StatefulComponent {
  const ThemeToggle({super.key});

  @override
  State<ThemeToggle> createState() => _ThemeToggleState();
}

class _ThemeToggleState extends State<ThemeToggle> {
  String theme = defaultTheme;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      theme = web.document.documentElement?.getAttribute('data-theme') ?? defaultTheme;
    }
  }

  void _toggle() {
    setState(() => theme = theme == 'dark' ? 'light' : 'dark');
    web.document.documentElement?.setAttribute('data-theme', theme);
    try {
      web.window.localStorage.setItem(themeStorageKey, theme);
    } catch (_) {}
  }

  @override
  Component build(BuildContext context) {
    final light = theme == 'light';
    return button(
      classes: 'br-btn br-btn--ghost',
      attributes: {'type': 'button', 'aria-pressed': '$light'},
      onClick: _toggle,
      [.text('Світла тема')],
    );
  }
}
