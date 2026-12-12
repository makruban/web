import 'package:jaspr/jaspr.dart';
import 'package:universal_web/web.dart' as web;

/// Чи ввімкнено в системі зменшення руху. На сервері завжди false.
bool reducedMotion() {
  if (!kIsWeb) return false;
  try {
    return web.window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  } catch (_) {
    return false;
  }
}
