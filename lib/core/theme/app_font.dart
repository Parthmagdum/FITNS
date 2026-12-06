/// The typefaces on offer under Settings → Themes & appearance, all
/// bundled (assets/fonts, SIL OFL): the app is offline.
///
/// The name is what gets stored, so **never rename a value**. Add new ones
/// at the end.
enum AppFont {
  inter('Inter', 'Inter', 'Clean and neutral'),
  outfit('Outfit', 'Outfit', 'Round and friendly'),
  spaceGrotesk('Space Grotesk', 'SpaceGrotesk', 'Sporty and techy'),
  sora('Sora', 'Sora', 'Wide and bold'),
  manrope('Manrope', 'Manrope', 'Modern and crisp'),
  jakarta('Plus Jakarta', 'PlusJakartaSans', 'Sleek and premium');

  const AppFont(this.label, this.family, this.mood);

  final String label;

  /// The family name in pubspec.yaml.
  final String family;

  /// A few words on how it feels.
  final String mood;

  static const fallback = AppFont.inter;

  static AppFont byName(String? name) => values.asNameMap()[name] ?? fallback;
}
