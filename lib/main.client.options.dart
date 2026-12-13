// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/client.dart';

import 'package:byruban/components/calculator.dart' deferred as _calculator;
import 'package:byruban/components/chat_demo.dart' deferred as _chat_demo;
import 'package:byruban/components/contact_form.dart' deferred as _contact_form;
import 'package:byruban/components/day_demo.dart' deferred as _day_demo;
import 'package:byruban/components/mobile_menu.dart' deferred as _mobile_menu;
import 'package:byruban/components/nav_watcher.dart' deferred as _nav_watcher;
import 'package:byruban/components/screens_gallery.dart'
    deferred as _screens_gallery;
import 'package:byruban/components/sleep_block.dart' deferred as _sleep_block;
import 'package:byruban/components/theme_toggle.dart' deferred as _theme_toggle;

/// Default [ClientOptions] for use with your Jaspr project.
///
/// Use this to initialize Jaspr **before** calling [runApp].
///
/// Example:
/// ```dart
/// import 'main.client.options.dart';
///
/// void main() {
///   Jaspr.initializeApp(
///     options: defaultClientOptions,
///   );
///
///   runApp(...);
/// }
/// ```
ClientOptions get defaultClientOptions => ClientOptions(
  clients: {
    'calculator': ClientLoader(
      (p) => _calculator.Calculator(),
      loader: _calculator.loadLibrary,
    ),
    'chat_demo': ClientLoader(
      (p) => _chat_demo.ChatDemo(),
      loader: _chat_demo.loadLibrary,
    ),
    'contact_form': ClientLoader(
      (p) => _contact_form.ContactForm(),
      loader: _contact_form.loadLibrary,
    ),
    'day_demo': ClientLoader(
      (p) => _day_demo.DayDemo(),
      loader: _day_demo.loadLibrary,
    ),
    'mobile_menu': ClientLoader(
      (p) => _mobile_menu.MobileMenu(),
      loader: _mobile_menu.loadLibrary,
    ),
    'nav_watcher': ClientLoader(
      (p) => _nav_watcher.NavWatcher(),
      loader: _nav_watcher.loadLibrary,
    ),
    'screens_gallery': ClientLoader(
      (p) => _screens_gallery.ScreensGallery(),
      loader: _screens_gallery.loadLibrary,
    ),
    'sleep_block': ClientLoader(
      (p) => _sleep_block.SleepBlock(),
      loader: _sleep_block.loadLibrary,
    ),
    'theme_toggle': ClientLoader(
      (p) => _theme_toggle.ThemeToggle(),
      loader: _theme_toggle.loadLibrary,
    ),
  },
);
