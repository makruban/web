import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/nav_icons.dart';
import '../constants/contacts.dart';
import '../constants/nav.dart';
import '../sections/hero.dart';
import '../sections/day.dart';
import '../sections/why.dart';
import '../sections/examples.dart';
import '../sections/sleep.dart';
import '../sections/who.dart';
import '../sections/process.dart';
import '../sections/demo.dart';
import '../sections/calc.dart';
import '../sections/trust.dart';
import '../sections/about.dart';
import '../sections/faq.dart';
import '../sections/contact.dart';
import '../sections/site_footer.dart';
import '../sections/site_header.dart';

/// Головна сторінка (українська). Зібрана з артборду Prosto.dc.html на полотні.
/// Кожен блок — окремий компонент у lib/sections/, інтерактивні частини — у lib/components/.
class Home extends StatelessComponent {
  const Home({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'br-page', [
      a(href: '#main', classes: 'br-skip', [.text('Перейти до змісту')]),
      const SiteHeader(),
      main_(id: 'main', [
        const HeroSection(),
        const DaySection(),
        const WhySection(),
        const SleepSection(),
        const ExamplesSection(),
        const WhoSection(),
        const ProcessSection(),
        const DemoSection(),
        const CalcSection(),
        const TrustSection(),
        const AboutSection(),
        const FaqSection(),
        const ContactSection(),
      ]),
      const SiteFooter(),
      // Плаваюча панель на телефоні: запис і швидкий Telegram.
      // Ховається на першому екрані й у блоці «Розмова» (див. NavWatcher).
      div(classes: 'br-mobilecta', [
        a(href: contactHref, classes: 'br-btn br-btn--primary br-mobilecta__main', [
          .text('Записатися на розмову '),
          span(classes: 'br-btn__arrow', attributes: {'aria-hidden': 'true'}, [.text('→')]),
        ]),
        a(
          href: telegramHref,
          classes: 'br-btn br-mobilecta__tg',
          attributes: {'aria-label': 'Написати в Telegram'},
          [navIcon('send')],
        ),
      ]),
    ]);
  }
}
