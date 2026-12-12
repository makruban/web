import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// Підвал сторінки.
class SiteFooter extends StatelessComponent {
  const SiteFooter({super.key});

  @override
  Component build(BuildContext context) {
    return footer(styles: Styles(raw: {'border-top': '1px solid var(--line)'}), [
      div(
        classes: 'br-wrap',
        styles: Styles(
          raw: {
            'display': 'flex',
            'flex-wrap': 'wrap',
            'align-items': 'center',
            'justify-content': 'space-between',
            'gap': '16px',
            'padding-top': '28px',
            'padding-bottom': '28px',
          },
        ),
        [
          span(classes: 'br-mono', styles: Styles(raw: {'font-size': '13px', 'color': 'var(--ink-muted)'}), [
            .text('© 2026 [Ім\'я Прізвище] · byruban.com'),
          ]),
          div(styles: Styles(raw: {'display': 'flex', 'flex-wrap': 'wrap', 'align-items': 'center', 'gap': '24px'}), [
            a(href: '#', classes: 'br-nav__link', [.text('Політика конфіденційності')]),
            a(href: '#', classes: 'br-nav__link', attributes: {'lang': 'en'}, [.text('EN')]),
          ]),
        ],
      ),
    ]);
  }
}
