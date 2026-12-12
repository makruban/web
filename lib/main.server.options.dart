// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/server.dart';
import 'package:byruban/components/calculator.dart' as _calculator;
import 'package:byruban/components/chat_demo.dart' as _chat_demo;
import 'package:byruban/components/contact_form.dart' as _contact_form;
import 'package:byruban/components/day_demo.dart' as _day_demo;
import 'package:byruban/components/examples_tabs.dart' as _examples_tabs;
import 'package:byruban/components/mobile_menu.dart' as _mobile_menu;
import 'package:byruban/components/nav_watcher.dart' as _nav_watcher;
import 'package:byruban/components/theme_toggle.dart' as _theme_toggle;

/// Default [ServerOptions] for use with your Jaspr project.
///
/// Use this to initialize Jaspr **before** calling [runApp].
///
/// Example:
/// ```dart
/// import 'main.server.options.dart';
///
/// void main() {
///   Jaspr.initializeApp(
///     options: defaultServerOptions,
///   );
///
///   runApp(...);
/// }
/// ```
ServerOptions get defaultServerOptions => ServerOptions(
  clientId: 'main.client.dart.js',
  clients: {
    _calculator.Calculator: ClientTarget<_calculator.Calculator>('calculator'),
    _chat_demo.ChatDemo: ClientTarget<_chat_demo.ChatDemo>('chat_demo'),
    _contact_form.ContactForm: ClientTarget<_contact_form.ContactForm>(
      'contact_form',
    ),
    _day_demo.DayDemo: ClientTarget<_day_demo.DayDemo>('day_demo'),
    _examples_tabs.ExamplesTabs: ClientTarget<_examples_tabs.ExamplesTabs>(
      'examples_tabs',
    ),
    _mobile_menu.MobileMenu: ClientTarget<_mobile_menu.MobileMenu>(
      'mobile_menu',
    ),
    _nav_watcher.NavWatcher: ClientTarget<_nav_watcher.NavWatcher>(
      'nav_watcher',
    ),
    _theme_toggle.ThemeToggle: ClientTarget<_theme_toggle.ThemeToggle>(
      'theme_toggle',
    ),
  },
);
