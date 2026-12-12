/// The looks on offer, as in XPENC: Classic, Noir and Glass. Classic and
/// Noir also take a brightness (light, dark or the phone's); Glass takes
/// its brightness from its wallpaper.
enum ThemeStyle {
  classic('Classic', 'Clean and monochrome'),
  noir('Noir', 'Heavy type, ink outlines, coral'),
  glass('Glass', 'Frosted cards over a wallpaper');

  const ThemeStyle(this.label, this.description);
  final String label;
  final String description;

  bool get hasModes => this != glass;
}

/// Light, dark, or whatever the phone is set to.
enum LookMode {
  light('Light'),
  dark('Dark'),
  system('System');

  const LookMode(this.label);
  final String label;
}

/// What's picked: a style and, for Classic and Noir, a brightness.
typedef Look = ({ThemeStyle style, LookMode mode});

/// Reads `Settings.themeMode`. Classic is stored as before (`light`, `dark`,
/// `system`) so older backups still read; Noir as `noir:<mode>`; Glass as
/// `glass`. The themes earlier versions had (Midnight, Forest, Sand, Rose)
/// become Classic in their own brightness.
Look parseLook(String? raw) {
  final value = raw ?? 'light';
  if (value == 'glass') return (style: ThemeStyle.glass, mode: LookMode.light);
  final noir = value.startsWith('noir');
  final mode = switch (noir ? value.split(':').skip(1).firstOrNull : value) {
    'dark' || 'midnight' || 'forest' => LookMode.dark,
    'system' => LookMode.system,
    _ => LookMode.light,
  };
  return (style: noir ? ThemeStyle.noir : ThemeStyle.classic, mode: mode);
}

/// How [look] is stored in `Settings.themeMode`.
String lookName(Look look) => switch (look.style) {
  ThemeStyle.glass => 'glass',
  ThemeStyle.noir => 'noir:${look.mode.name}',
  ThemeStyle.classic => look.mode.name,
};

/// `Classic · Dark`, `Noir · System`, `Glass`.
String lookLabel(Look look) => look.style.hasModes
    ? '${look.style.label} · ${look.mode.label}'
    : look.style.label;
