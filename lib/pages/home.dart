import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../sections/hero.dart';
import '../sections/day.dart';
import '../sections/why.dart';
import '../sections/examples.dart';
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
      a(href: '#contact', classes: 'br-btn br-btn--primary br-mobilecta', [
        .text('Записатися на розмову '),
        span(classes: 'br-btn__arrow', attributes: {'aria-hidden': 'true'}, [.text('→')]),
      ]),
    ]);
  }
}
