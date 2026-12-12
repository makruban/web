import 'package:jaspr/jaspr.dart';

/// Невеликі SVG-іконки навігації. Декоративні: приховані від екранних читачів.
Component navIcon(String name, {int size = 20}) {
  final paths = switch (name) {
    'menu' => ['M4 7h16', 'M4 12h16', 'M4 17h16'],
    'close' => ['M6 6l12 12', 'M18 6L6 18'],
    'up' => ['M12 19V5', 'M6 11l6-6 6 6'],
    // Паперовий літачок (Telegram) — проста геометрія, не логотип.
    'send' => ['M21 3L3 10.5l7 2.5 2.5 7L21 3z', 'M10 13l5-5'],
    _ => <String>[],
  };
  return Component.element(
    tag: 'svg',
    attributes: {
      'width': '$size',
      'height': '$size',
      'viewBox': '0 0 24 24',
      'fill': 'none',
      'stroke': 'currentColor',
      'stroke-width': '1.6',
      'stroke-linecap': 'round',
      'stroke-linejoin': 'round',
      'aria-hidden': 'true',
      'focusable': 'false',
    },
    children: [for (final d in paths) Component.element(tag: 'path', attributes: {'d': d})],
  );
}
