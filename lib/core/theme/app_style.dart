// The three looks are XPENC's (https://github.com/PATILYASHH/XPENC — MIT
// License, Copyright (c) 2026 Yash Patil), value for value. See CREDITS.md.

import 'package:flutter/material.dart';

/// The looks FITNS comes in, the same three as XPENC.
///
/// The name is what gets stored, so **never rename a value**.
enum AppStyle {
  classic('Classic', 'Clean black and white. Flat cards, quick pages.'),
  noir('Noir', 'Bold headings, ink outlines, sharp icons.'),
  glass('Glass', 'Frosted cards on black, like iOS.');

  const AppStyle(this.label, this.blurb);

  final String label;
  final String blurb;
}

/// What Settings stores in `themeMode`: a look, and whether it's light,
/// dark or the phone's choice — `classic:light`, `noir:system`. Glass is
/// always dark, but keeps the mode so going back to another look restores
/// it.
@immutable
class StyleChoice {
  const StyleChoice(this.style, [this.mode = ThemeMode.system]);

  final AppStyle style;
  final ThemeMode mode;

  static const fallback = StyleChoice(AppStyle.classic, ThemeMode.light);

  /// Also reads what FITNS stored before it had three looks: `light`,
  /// `dark` and `system` are Classic, and the colour themes that have gone
  /// are Classic in the closest mode.
  factory StyleChoice.parse(String? stored) {
    switch (stored) {
      case null:
        return fallback;
      case 'midnight' || 'forest':
        return const StyleChoice(AppStyle.classic, ThemeMode.dark);
      case 'sand' || 'rose':
        return const StyleChoice(AppStyle.classic, ThemeMode.light);
      case 'glass':
        return const StyleChoice(AppStyle.glass, ThemeMode.dark);
    }
    final parts = stored.split(':');
    final style = AppStyle.values.asNameMap()[parts.first];
    final mode = ThemeMode.values.asNameMap()[parts.last];
    if (style == null && mode == null) return fallback;
    return StyleChoice(style ?? AppStyle.classic, mode ?? ThemeMode.system);
  }

  String get stored => '${style.name}:${mode.name}';

  /// The mode the app runs in: Glass only comes in dark.
  ThemeMode get effectiveMode =>
      style == AppStyle.glass ? ThemeMode.dark : mode;

  StyleChoice withStyle(AppStyle s) => StyleChoice(s, mode);
  StyleChoice withMode(ThemeMode m) => StyleChoice(style, m);

  @override
  bool operator ==(Object other) =>
      other is StyleChoice && other.style == style && other.mode == mode;

  @override
  int get hashCode => Object.hash(style, mode);

  @override
  String toString() => stored;
}

/// Everything about a look that isn't a colour: corners, outlines, type,
/// and how much it moves (XPENC's ThemeShape).
@immutable
class AppLook extends ThemeExtension<AppLook> {
  const AppLook({
    required this.style,
    required this.controlRadius,
    required this.cardRadius,
    required this.headlineWeight,
    required this.headlineSpacing,
    required this.borderWidth,
    required this.heroColors,
    this.displayFamily,
    this.bodyFamily,
    this.titleWeight = FontWeight.w900,
    this.titleSpacing = -2.2,
    this.titleSize = 46,
    this.sharpIcons = false,
    this.brisk = false,
    this.dividers = true,
  });

  final AppStyle style;
  final double controlRadius;
  final double cardRadius;
  final FontWeight headlineWeight;
  final double headlineSpacing;

  /// Cards' outline. Above 1, it's the ink outline Noir is known for.
  final double borderWidth;

  /// The hero card's wash, dark enough for white text. Empty: the accent's
  /// own gradient.
  final List<Color> heroColors;

  /// The look's own type, used unless a font is picked in Settings.
  final String? displayFamily;
  final String? bodyFamily;

  /// The big title over each tab.
  final FontWeight titleWeight;
  final double titleSpacing;
  final double titleSize;

  /// Square-cornered icons where Material has them.
  final bool sharpIcons;

  /// Motion only confirms what happened: nothing staggers in or springs.
  final bool brisk;
  final bool dividers;

  static const classic = AppLook(
    style: AppStyle.classic,
    controlRadius: 20,
    cardRadius: 24,
    headlineWeight: FontWeight.w700,
    headlineSpacing: -0.4,
    borderWidth: 1,
    heroColors: [Color(0xFF26262B), Color(0xFF141416)],
    titleWeight: FontWeight.w800,
    titleSpacing: -1.8,
    titleSize: 42,
    brisk: true,
  );

  static const noir = AppLook(
    style: AppStyle.noir,
    controlRadius: 18,
    cardRadius: 22,
    headlineWeight: FontWeight.w800,
    headlineSpacing: -0.6,
    borderWidth: 1.6,
    heroColors: [Color(0xFF2A1220), Color(0xFF1B1118), Color(0xFF17131C)],
    displayFamily: 'Sora',
    bodyFamily: 'Manrope',
    titleWeight: FontWeight.w800,
    titleSpacing: -2,
    titleSize: 42,
    sharpIcons: true,
    dividers: false,
  );

  static const glass = AppLook(
    style: AppStyle.glass,
    controlRadius: 14,
    cardRadius: 22,
    headlineWeight: FontWeight.w700,
    headlineSpacing: -0.8,
    borderWidth: 0.5,
    heroColors: [],
  );

  static AppLook byStyle(AppStyle style) => switch (style) {
    AppStyle.classic => classic,
    AppStyle.noir => noir,
    AppStyle.glass => glass,
  };

  static AppLook of(BuildContext context) =>
      Theme.of(context).extension<AppLook>() ?? classic;

  bool get outlined => borderWidth > 1;

  @override
  AppLook copyWith() => this;

  @override
  AppLook lerp(AppLook? other, double t) =>
      t < 0.5 || other == null ? this : other;
}

/// An icon in the look's own cut: square-cornered under Noir.
class LookIcon extends StatelessWidget {
  const LookIcon(this.icon, {super.key, this.size, this.color});

  final IconData icon;
  final double? size;
  final Color? color;

  @override
  Widget build(BuildContext context) => Icon(
    AppLook.of(context).sharpIcons ? _sharp[icon] ?? icon : icon,
    size: size,
    color: color,
  );
}

/// The glyphs on the tab bar and Today, sharpened. Outlined ones have no
/// sharp form in Material and stay as they are. Not `const`: [IconData]
/// overrides `==`.
final Map<IconData, IconData> _sharp = {
  Icons.today: Icons.today_sharp,
  Icons.fitness_center: Icons.fitness_center_sharp,
  Icons.restaurant: Icons.restaurant_sharp,
  Icons.monitor_weight: Icons.monitor_weight_sharp,
  Icons.auto_awesome: Icons.auto_awesome_sharp,
  Icons.play_arrow_rounded: Icons.play_arrow_sharp,
  Icons.directions_walk: Icons.directions_walk_sharp,
  Icons.directions_run: Icons.directions_run_sharp,
  Icons.directions_bike: Icons.directions_bike_sharp,
  Icons.bolt_rounded: Icons.bolt_sharp,
  Icons.bedtime: Icons.bedtime_sharp,
  Icons.water_drop: Icons.water_drop_sharp,
  Icons.chevron_right: Icons.chevron_right_sharp,
  Icons.local_fire_department_rounded: Icons.local_fire_department_sharp,
};
