import 'package:flutter/material.dart' show Brightness, Color, HSLColor;

/// The accent colours on offer under Settings → Appearance: progress rings,
/// the selected tab, the FITNS button, highlights. Each has a shade for
/// light pages and a brighter one for dark.
///
/// The name is what gets stored, so **never rename a value**. Add new ones
/// at the end.
enum AccentColor {
  orange('Orange', Color(0xFFEA580C), Color(0xFFFF7A2F)),
  blue('Blue', Color(0xFF2563EB), Color(0xFF4F8DFF)),
  green('Green', Color(0xFF16A34A), Color(0xFF34D06C)),
  purple('Purple', Color(0xFF7C3AED), Color(0xFFA37BFF)),
  pink('Pink', Color(0xFFDB2777), Color(0xFFFF5FA2)),
  teal('Teal', Color(0xFF0D9488), Color(0xFF2DD4BF)),
  red('Red', Color(0xFFDC2626), Color(0xFFFF5A5A));

  const AccentColor(this.label, this.light, this.dark);

  final String label;
  final Color light;
  final Color dark;

  static const fallback = AccentColor.orange;

  static AccentColor byName(String? name) =>
      values.asNameMap()[name] ?? fallback;

  Color forBrightness(Brightness b) => b == Brightness.dark ? dark : light;
}

/// Text and icons on [accent]: white while it stands out (3:1), else ink —
/// the brighter shades for dark pages are too light for white.
Color inkOn(Color accent) => accent.computeLuminance() > 0.3
    ? const Color(0xFF1B1118)
    : const Color(0xFFFFFFFF);

/// [accent], or the shade of it deep enough to go with white: as a wash
/// under white text, or an icon on a white button.
Color deepEnoughForWhite(Color accent) {
  var hsl = HSLColor.fromColor(accent);
  while (hsl.toColor().computeLuminance() > 0.26 && hsl.lightness > 0.2) {
    hsl = hsl.withLightness(hsl.lightness - 0.01);
  }
  return hsl.toColor();
}
