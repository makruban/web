import 'dart:async';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:universal_web/js_interop.dart';
import 'package:universal_web/web.dart' as web;

import '../constants/motion.dart';
import 'screens_mockups.dart';

/// Ключ у localStorage і подія, через які перший екран («Оберіть свій бізнес», промпт 1
/// з файла 06) передає обраний тип бізнесу: 'one' | 'many' | 'prod' | 'online' | 'services'.
/// Поки вибору на першому екрані немає, галерея показує «Усе».
const businessStorageKey = 'byruban-business';
const businessEvent = 'byruban:business';

const _filters = [
  ('all', 'Усе'),
  ('one', 'Одна точка'),
  ('many', 'Багато точок'),
  ('prod', 'Виробництво'),
  ('online', 'Продаж онлайн'),
  ('services', 'Послуги'),
];

/// Галерея «Як це виглядає на екрані»: 9 намальованих макетів, фільтри за типом роботи,
/// перегляд на весь екран і кнопка, що веде до форми.
///
/// Анімації — у web/styles/screens.css. Тут лише класи стану:
/// - `is-seen` — картка вперше на екрані, її головний елемент «оживає» один раз;
/// - `is-out` — картка не підходить під фільтр;
/// - `is-fading` — сітка зникає на 0,2 с, поки змінюється фільтр.
@client
class ScreensGallery extends StatefulComponent {
  const ScreensGallery({super.key});

  @override
  State<ScreensGallery> createState() => _ScreensGalleryState();
}

class _ScreensGalleryState extends State<ScreensGallery> {
  String filter = 'all';
  bool fading = false;
  String? open;
  String? lastOpened;
  String announce = '';
  final Set<String> seen = {};

  web.IntersectionObserver? _observer;
  web.EventListener? _onBusiness;
  Timer? _fadeTimer;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) Future(_start);
  }

  @override
  void dispose() {
    _observer?.disconnect();
    _fadeTimer?.cancel();
    if (_onBusiness != null) web.window.removeEventListener(businessEvent, _onBusiness);
    super.dispose();
  }

  void _start() {
    _loadBusiness(animate: false);
    _onBusiness = ((web.Event _) => _loadBusiness(animate: true)).toJS;
    web.window.addEventListener(businessEvent, _onBusiness);
    if (reducedMotion()) return;
    _observer = web.IntersectionObserver(
      ((JSArray<web.IntersectionObserverEntry> entries, web.IntersectionObserver obs) {
        final add = <String>[];
        for (final e in entries.toDart) {
          if (e.isIntersecting && e.intersectionRatio >= 0.3) {
            add.add(e.target.getAttribute('data-id') ?? '');
            obs.unobserve(e.target);
          }
        }
        if (add.isNotEmpty) setState(() => seen.addAll(add));
      }).toJS,
      web.IntersectionObserverInit(threshold: [0.0.toJS, 0.3.toJS].toJS),
    );
    for (final it in screenItems) {
      final el = web.document.getElementById('sc-${it.id}');
      if (el != null) _observer!.observe(el);
    }
  }

  /// Тип бізнесу з першого екрана, якщо відвідувач його обрав.
  void _loadBusiness({required bool animate}) {
    try {
      final v = web.window.localStorage.getItem(businessStorageKey);
      if (v == null || !_filters.any((f) => f.$1 == v)) return;
      if (animate) {
        _setFilter(v);
      } else {
        setState(() => filter = v);
      }
    } catch (_) {}
  }

  bool _visible(ScreenItem it) => filter == 'all' || it.tags.contains(filter);

  String _countText(int n) {
    final m10 = n % 10, m100 = n % 100;
    final word = (m10 == 1 && m100 != 11)
        ? 'приклад'
        : (m10 >= 2 && m10 <= 4 && (m100 < 12 || m100 > 14))
        ? 'приклади'
        : 'прикладів';
    return 'Показано $n $word';
  }

  void _setFilter(String k) {
    if (k == filter && !fading) return;
    _fadeTimer?.cancel();
    void apply() => setState(() {
      filter = k;
      fading = false;
      announce = _countText(screenItems.where(_visible).length);
    });
    if (reducedMotion()) {
      apply();
      return;
    }
    setState(() => fading = true);
    _fadeTimer = Timer(const Duration(milliseconds: 200), () {
      if (mounted) apply();
    });
  }

  web.HTMLDialogElement? get _dialog => web.document.getElementById('scd') as web.HTMLDialogElement?;

  void _open(String id) {
    setState(() {
      open = id;
      lastOpened = id;
    });
    final d = _dialog;
    if (d != null && !d.open) d.showModal();
  }

  void _close() => _dialog?.close();

  void _onClosed(web.Event _) {
    final back = open;
    setState(() => open = null);
    if (back != null) {
      (web.document.getElementById('sc-open-$back') as web.HTMLElement?)?.focus();
    }
  }

  void _toForm() {
    final it = screenItems.where((s) => s.id == lastOpened).firstOrNull;
    final ta = web.document.getElementById('f-process') as web.HTMLTextAreaElement?;
    if (ta != null && it != null) {
      final line = 'Хочу як на прикладі «${it.title}»';
      final v = ta.value;
      if (!v.contains(line)) {
        ta.value = v.trim().isEmpty ? line : '${v.trimRight()}\n$line';
        ta.dispatchEvent(web.Event('input'));
      }
    }
    final target = ta ?? web.document.getElementById('contact');
    target?.scrollIntoView(
      web.ScrollIntoViewOptions(behavior: reducedMotion() ? 'auto' : 'smooth', block: 'center'),
    );
    if (ta != null) ta.focus(web.FocusOptions(preventScroll: true));
  }

  @override
  Component build(BuildContext context) {
    final openItem = screenItems.where((s) => s.id == open).firstOrNull;
    return div(id: 'screens', classes: 'sc-wrap', [
      div(
        classes: 'sc-filters',
        attributes: {'role': 'group', 'aria-label': 'Показати приклади за типом роботи'},
        [
          for (final (key, label) in _filters)
            Component.element(
              tag: 'button',
              classes: 'sc-chip',
              attributes: {
                'type': 'button',
                'aria-pressed': '${filter == key}',
                'data-track': 'screens-filter',
                'data-filter': key,
              },
              events: {'click': (_) => _setFilter(key)},
              children: [.text(label)],
            ),
        ],
      ),
      p(classes: 'br-sr', attributes: {'aria-live': 'polite'}, [.text(announce)]),
      div(classes: 'sc-grid${fading ? ' is-fading' : ''}', [
        for (final it in screenItems) _card(it),
      ]),
      div(classes: 'sc-foot', [
        p(classes: 'sc-foot__note', [
          .text(
            'Ілюстрації з вигаданими даними. Я підключаю AI до програм, якими ви вже користуєтесь: напряму, через вивантаження або файли.',
          ),
        ]),
        Component.element(
          tag: 'button',
          classes: 'br-btn br-btn--primary sc-foot__btn',
          attributes: {'type': 'button', 'data-track': 'screens-to-form'},
          events: {'click': (_) => _toForm()},
          children: [
            .text('Хочу побачити це на моїх даних '),
            span(classes: 'br-btn__arrow', attributes: {'aria-hidden': 'true'}, [.text('→')]),
          ],
        ),
      ]),
      Component.element(
        tag: 'dialog',
        id: 'scd',
        classes: 'scd',
        // `open` тримаємо і в розмітці: інакше перебудова зніме атрибут з уже відкритого вікна.
        attributes: {'aria-labelledby': 'scd-title', if (open != null) 'open': ''},
        events: {'close': _onClosed},
        children: [
          div(classes: 'scd__bar', [
            div(classes: 'scd__head', [
              span(classes: 'sc__tag', [.text('Ілюстрація · дані вигадані')]),
              h2(id: 'scd-title', classes: 'scd__title', [.text(openItem?.title ?? '')]),
            ]),
            Component.element(
              tag: 'button',
              classes: 'scd__close',
              attributes: {'type': 'button'},
              events: {'click': (_) => _close()},
              children: [
                span(classes: 'scd__x', attributes: {'aria-hidden': 'true'}, [.text('×')]),
                .text('Закрити'),
              ],
            ),
          ]),
          div(classes: 'scd__body', [
            if (openItem != null) ...[
              div(classes: 'scd__stage scd__stage--${openItem.kind.name}', [screenMockup(openItem)]),
              div(classes: 'scd__about', [
                h3(classes: 'scd__k', [.text('Що тут відбувається')]),
                p(classes: 'scd__t', [.text(openItem.about)]),
              ]),
            ],
          ]),
        ],
      ),
    ]);
  }

  Component _card(ScreenItem it) {
    final cls = StringBuffer('sc sc--${it.kind.name}');
    if (!_visible(it)) cls.write(' is-out');
    if (seen.contains(it.id)) cls.write(' is-seen');
    return figure(
      id: 'sc-${it.id}',
      classes: cls.toString(),
      attributes: {'data-id': it.id, 'aria-labelledby': 'sc-t-${it.id}'},
      [
        div(
          classes: 'sc__stage',
          attributes: {'data-track': 'screens-open'},
          events: {'click': (_) => _open(it.id)},
          [screenMockup(it)],
        ),
        figcaption(classes: 'sc__cap', [
          span(classes: 'sc__tag', [.text('Ілюстрація · дані вигадані')]),
          span(id: 'sc-t-${it.id}', classes: 'sc__title', [.text(it.title)]),
          span(classes: 'sc__note', [.text(it.note)]),
          Component.element(
            tag: 'button',
            id: 'sc-open-${it.id}',
            classes: 'sc__open',
            attributes: {'type': 'button', 'data-track': 'screens-open'},
            events: {'click': (_) => _open(it.id)},
            children: [.text('Відкрити повністю')],
          ),
        ]),
      ],
    );
  }
}
