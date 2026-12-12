import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:universal_web/js_interop.dart';
import 'package:universal_web/web.dart' as web;

import '../constants/nav.dart';

/// Стежить за прокруткою сторінки:
/// - смужка прогресу під шапкою;
/// - поточний розділ: підсвітка в шапці й меню, назва розділу в шапці на телефоні
///   (атрибут `data-section` на `<html>` і `aria-current` на посиланнях `a[data-nav]`);
/// - плаваюча кнопка запису ховається, поки видно іншу кнопку запису (перший екран, підвал) або блок «Розмова»
///   (атрибут `data-cta` на `<html>`).
@client
class NavWatcher extends StatefulComponent {
  const NavWatcher({super.key});

  @override
  State<NavWatcher> createState() => _NavWatcherState();
}

class _NavWatcherState extends State<NavWatcher> {
  final Map<String, String> _groupOf = {
    for (final s in navSections)
      for (final b in s.blocks) b: s.key,
  };
  final Set<String> _ctaBlockers = {};
  bool _frame = false;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) Future(_start);
  }

  void _start() {
    final root = web.document.documentElement;
    if (root == null) return;

    // Прогрес прокрутки.
    web.window.addEventListener(
      'scroll',
      ((web.Event _) {
        if (_frame) return;
        _frame = true;
        web.window.requestAnimationFrame(((num _) {
          _frame = false;
          _paintProgress();
        }).toJS);
      }).toJS,
      web.AddEventListenerOptions(passive: true),
    );
    web.window.addEventListener('resize', ((web.Event _) => _paintProgress()).toJS);
    _paintProgress();

    // Поточний розділ: блок, що перетинає смугу трохи вище середини екрана.
    final spy = web.IntersectionObserver(
      ((JSArray<web.IntersectionObserverEntry> entries, web.IntersectionObserver _) {
        for (final e in entries.toDart) {
          if (!e.isIntersecting) continue;
          _setCurrent(_groupOf[e.target.id]);
        }
      }).toJS,
      web.IntersectionObserverInit(rootMargin: '-40% 0px -55% 0px'),
    );
    final sections = web.document.querySelectorAll('main section[id]');
    for (var i = 0; i < sections.length; i++) {
      final el = sections.item(i);
      if (el != null) spy.observe(el as web.Element);
    }

    // Плаваюча кнопка: не показуємо, поки видно кнопку першого екрана або блок «Розмова».
    final cta = web.IntersectionObserver(
      ((JSArray<web.IntersectionObserverEntry> entries, web.IntersectionObserver _) {
        for (final e in entries.toDart) {
          final name = e.target.id.isNotEmpty ? e.target.id : e.target.className;
          if (e.isIntersecting) {
            _ctaBlockers.add(name);
          } else {
            _ctaBlockers.remove(name);
          }
        }
        root.setAttribute('data-cta', _ctaBlockers.isEmpty ? 'show' : 'hide');
      }).toJS,
    );
    final heroCta = web.document.querySelector('#top .br-btn--primary');
    final contact = web.document.getElementById('contact');
    if (heroCta != null) cta.observe(heroCta);
    if (contact != null) cta.observe(contact);
    // У підвалі є своя кнопка запису.
    final footCta = web.document.querySelector('.br-foot__cta');
    if (footCta != null) cta.observe(footCta);
    if (heroCta == null && contact == null) root.setAttribute('data-cta', 'show');
  }

  void _paintProgress() {
    final bar = web.document.querySelector('.br-progress__bar') as web.HTMLElement?;
    if (bar == null) return;
    final max = web.document.documentElement!.scrollHeight - web.window.innerHeight;
    final p = max <= 0 ? 0.0 : (web.window.scrollY / max).clamp(0.0, 1.0);
    bar.style.transform = 'scaleX(${p.toStringAsFixed(4)})';
  }

  void _setCurrent(String? key) {
    final root = web.document.documentElement!;
    if (key == null) {
      root.removeAttribute('data-section');
    } else {
      root.setAttribute('data-section', key);
    }
    final links = web.document.querySelectorAll('a[data-nav]');
    for (var i = 0; i < links.length; i++) {
      final a = links.item(i) as web.Element?;
      if (a == null) continue;
      if (key != null && a.getAttribute('data-nav') == key) {
        a.setAttribute('aria-current', 'true');
      } else {
        a.removeAttribute('aria-current');
      }
    }
    final where = web.document.querySelector('.br-brand__where');
    if (where != null) {
      where.textContent = key == null ? '' : navSections.firstWhere((n) => n.key == key).label;
    }
  }

  @override
  Component build(BuildContext context) {
    return div(classes: 'br-progress', attributes: {'aria-hidden': 'true'}, [
      span(classes: 'br-progress__bar', []),
    ]);
  }
}
