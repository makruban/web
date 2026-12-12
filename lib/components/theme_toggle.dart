import 'package:jaspr/jaspr.dart';
import 'package:universal_web/web.dart' as web;

import '../constants/theme.dart';

/// Кнопка перемикання темної та світлої теми в шапці.
/// Вибір зберігається в браузері (localStorage).
@client
class ThemeToggle extends StatefulComponent {
  const ThemeToggle({super.key});

  @override
  State<ThemeToggle> createState() => _ThemeToggleState();
}

class _ThemeToggleState extends State<ThemeToggle> {
  String theme = defaultTheme;

  bool get isDark => theme == 'dark';
  bool get isLight => !isDark;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      theme = web.document.documentElement?.getAttribute('data-theme') ?? defaultTheme;
    }
  }

  void toggleTheme(web.Event _) {
    setState(() => theme = isDark ? 'light' : 'dark');
    web.document.documentElement?.setAttribute('data-theme', theme);
    try {
      web.window.localStorage.setItem(themeStorageKey, theme);
    } catch (_) {}
  }

  @override
  Component build(BuildContext context) {
    return Component.element(
      tag: 'button',
      classes: 'br-iconbtn',
      attributes: {'type': 'button', 'aria-label': 'Перемкнути світлу й темну тему'},
      events: {'click': toggleTheme},
      children: [
        if (isDark)
          Component.element(
            tag: 'svg',
            attributes: {
              'width': '20',
              'height': '20',
              'viewBox': '0 0 24 24',
              'fill': 'none',
              'stroke': 'currentColor',
              'stroke-width': '1.5',
              'stroke-linecap': 'round',
              'aria-hidden': 'true',
            },
            children: [
              Component.element(tag: 'circle', attributes: {'cx': '12', 'cy': '12', 'r': '4.5'}),
              Component.element(
                tag: 'path',
                attributes: {
                  'd':
                      'M12 2.5v2M12 19.5v2M2.5 12h2M19.5 12h2M5.3 5.3l1.4 1.4M17.3 17.3l1.4 1.4M5.3 18.7l1.4-1.4M17.3 6.7l1.4-1.4',
                },
              ),
            ],
          ),
        if (isLight)
          Component.element(
            tag: 'svg',
            attributes: {
              'width': '20',
              'height': '20',
              'viewBox': '0 0 24 24',
              'fill': 'none',
              'stroke': 'currentColor',
              'stroke-width': '1.5',
              'stroke-linecap': 'round',
              'stroke-linejoin': 'round',
              'aria-hidden': 'true',
            },
            children: [
              Component.element(
                tag: 'path',
                attributes: {'d': 'M20 14.5A8.5 8.5 0 0 1 9.5 4a8.5 8.5 0 1 0 10.5 10.5z'},
              ),
            ],
          ),
      ],
    );
  }
}
