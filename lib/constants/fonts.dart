/// Шрифтові пари сайту. Обидві — під ліцензією SIL OFL 1.1 і з повною
/// українською абеткою (ґ, є, і, ї, ʼ, ₴, №).
enum FontPair {
  /// Arsenal + Geist Mono — зараз на полотні за замовчуванням.
  arsenalGeist('arsenal-geist'),

  /// Onest + JetBrains Mono — шрифти дизайн-системи.
  onestJetbrains('onest-jetbrains');

  const FontPair(this.id);

  /// Значення атрибута data-fonts на `<html>` (див. web/styles/site.css).
  final String id;
}

/// Вибрана пара. Щоб змінити шрифти на всьому сайті, змініть лише цей рядок.
const fontPair = FontPair.onestJetbrains;
