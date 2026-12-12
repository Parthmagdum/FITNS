import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'accent.dart';
import 'app_font.dart';
import 'glass.dart';

export 'accent.dart';
export 'app_font.dart';
export 'glass.dart' show AppSurface, GlassBackdrop;

/// Every colour the theme varies. The monochrome pair is XPENC's Classic
/// palette value for value, so the two TRAKVRS apps read as siblings; only
/// the accent is FITNS's own.
///
/// The two rules a palette must obey (also XPENC's):
///  * [surfaceHigh] (cards) must be clearly distinct from [bg] (the page).
///  * [track] must read as a groove against [surfaceHigh], or an empty
///    progress bar is invisible.
@immutable
class Palette {
  const Palette({
    required this.brightness,
    required this.bg,
    required this.surface,
    required this.surfaceHigh,
    required this.track,
    required this.border,
    required this.text,
    required this.textMuted,
    required this.accent,
    required this.primary,
    required this.onPrimary,
  });

  final Brightness brightness;
  final Color bg;
  final Color surface;
  final Color surfaceHigh;
  final Color track;
  final Color border;
  final Color text;
  final Color textMuted;

  /// FITNS orange: progress rings, the active tab, a ticked-off set.
  final Color accent;

  /// Filled buttons. Monochrome — the text colour.
  final Color primary;
  final Color onPrimary;

  /// This palette with [accent] — its shade for this brightness.
  Palette withAccent(AccentColor accent) {
    final a = accent.forBrightness(brightness);
    return Palette(
      brightness: brightness,
      bg: bg,
      surface: surface,
      surfaceHigh: surfaceHigh,
      track: track,
      border: border,
      text: text,
      textMuted: textMuted,
      accent: a,
      primary: primary,
      onPrimary: onPrimary,
    );
  }

  static const light = Palette(
    brightness: Brightness.light,
    bg: Color(0xFFF4F3F1),
    surface: Color(0xFFF4F3F1),
    surfaceHigh: Color(0xFFFFFFFF),
    track: Color(0xFFEDEBE8),
    border: Color(0xFFE3E0DC),
    text: Color(0xFF0A0A0B),
    textMuted: Color(0xFF6B6B70),
    accent: Color(0xFFEA580C),
    primary: Color(0xFF0A0A0B),
    onPrimary: Color(0xFFFFFFFF),
  );

  /// True black, AMOLED friendly.
  static const dark = Palette(
    brightness: Brightness.dark,
    bg: Color(0xFF000000),
    surface: Color(0xFF0E0E10),
    surfaceHigh: Color(0xFF17171A),
    track: Color(0xFF232328),
    border: Color(0xFF2F2F35),
    text: Color(0xFFF5F5F6),
    textMuted: Color(0xFF9A9AA0),
    accent: Color(0xFFFF7A2F),
    primary: Color(0xFFF5F5F6),
    onPrimary: Color(0xFF0A0A0B),
  );

  /// Glass on a dark background (Black, Ocean, Nebula): XPENC's Liquid
  /// Glass, iOS's dark label colours, FITNS orange. Cards and sheets take
  /// their colours from the backdrop's [GlassTone].
  static const glass = Palette(
    brightness: Brightness.dark,
    bg: Color(0xFF000000),
    surface: Color(0xFF000000),
    surfaceHigh: Color(0xFF1C1C1E),
    track: Color(0x3D787880),
    border: Color(0x33FFFFFF),
    text: Color(0xFFF5F5F7),
    textMuted: Color(0xFF9C9CA3),
    accent: Color(0xFFFF7A2F),
    primary: Color(0xFFF5F5F7),
    onPrimary: Color(0xFF0A0A0B),
  );

  /// Noir, XPENC's value for value: cream paper and near-black ink, or
  /// ink-black with warm white; a coral accent of its own.
  static const noirLight = Palette(
    brightness: Brightness.light,
    bg: Color(0xFFF6F1EA),
    surface: Color(0xFFF6F1EA),
    surfaceHigh: Color(0xFFFFFDFA),
    track: Color(0xFFE9E0D5),
    border: Color(0xFF1B1118),
    text: Color(0xFF140D12),
    textMuted: Color(0xFF6E6268),
    accent: Color(0xFFE2541B),
    primary: Color(0xFF140D12),
    onPrimary: Color(0xFFFFF7EE),
  );

  static const noirDark = Palette(
    brightness: Brightness.dark,
    bg: Color(0xFF0B0A0E),
    surface: Color(0xFF0B0A0E),
    surfaceHigh: Color(0xFF18151B),
    track: Color(0xFF241E28),
    border: Color(0xFF3A3040),
    text: Color(0xFFF6F1EC),
    textMuted: Color(0xFF948C97),
    accent: Color(0xFFFF9645),
    primary: Color(0xFFFF9645),
    onPrimary: Color(0xFF1B1118),
  );

  /// Glass on a bright background (Aurora, White, Sunset): iOS's light
  /// label colours, FITNS orange.
  static const glassLight = Palette(
    brightness: Brightness.light,
    bg: Color(0xFFEFF2F8),
    surface: Color(0xFFEFF2F8),
    surfaceHigh: Color(0xFFFFFFFF),
    track: Color(0x1F787880),
    border: Color(0x243C3C43),
    text: Color(0xFF0A0A0F),
    textMuted: Color(0xFF65656D),
    accent: Color(0xFFEA580C),
    primary: Color(0xFF0A0A0F),
    onPrimary: Color(0xFFFFFFFF),
  );
}

/// One UI–inspired: large rounded cards, generous spacing, big titles.
/// Orange carries the main action on every screen; cards lift gently off
/// the page in light mode and get a hairline edge in dark.
class AppTheme {
  const AppTheme._();

  static const cardRadius = 24.0;
  static const controlRadius = 16.0;

  /// Inter, as in XPENC — a variable font, so one file covers every
  /// weight. Bundled in assets/fonts (SIL OFL, see Inter-OFL.txt).
  static const fontFamily = 'Inter';

  static ThemeData get light => of(Palette.light);
  static ThemeData get dark => of(Palette.dark);

  /// Light or dark with the accent and font picked in Settings.
  static ThemeData lightWith(
    AccentColor accent, [
    AppFont font = AppFont.fallback,
  ]) => of(Palette.light.withAccent(accent), font: font);
  static ThemeData darkWith(
    AccentColor accent, [
    AppFont font = AppFont.fallback,
  ]) => of(Palette.dark.withAccent(accent), font: font);

  /// The Liquid Glass look, after XPENC's, over [backdrop] — light glass
  /// on a bright one, dark on a dark one.
  static ThemeData glass([
    GlassBackdrop backdrop = GlassBackdrop.fallback,
    AccentColor accent = AccentColor.fallback,
    AppFont font = AppFont.fallback,
  ]) {
    final p = (backdrop.isDark ? Palette.glass : Palette.glassLight).withAccent(
      accent,
    );
    return _liquidGlass(of(p, font: font), p, backdrop);
  }

  /// Noir, after XPENC's: [Palette.noirLight] or [Palette.noirDark], heavier
  /// type everywhere and ink outlines on the cards in place of shadows. Its
  /// own coral unless another accent was picked.
  static ThemeData noir(
    Brightness brightness, [
    AccentColor accent = AccentColor.fallback,
    AppFont font = AppFont.fallback,
  ]) {
    final base = brightness == Brightness.dark
        ? Palette.noirDark
        : Palette.noirLight;
    final p = accent == AccentColor.fallback ? base : base.withAccent(accent);
    final t = of(p, font: font);
    TextStyle? heavy(TextStyle? s, FontWeight w) => s?.copyWith(fontWeight: w);
    final text = t.textTheme;
    return t.copyWith(
      textTheme: text.copyWith(
        displaySmall: heavy(text.displaySmall, FontWeight.w900),
        headlineLarge: heavy(text.headlineLarge, FontWeight.w900),
        headlineMedium: heavy(text.headlineMedium, FontWeight.w900),
        headlineSmall: heavy(text.headlineSmall, FontWeight.w800),
        titleLarge: heavy(text.titleLarge, FontWeight.w800),
        titleMedium: heavy(text.titleMedium, FontWeight.w700),
        titleSmall: heavy(text.titleSmall, FontWeight.w700),
        labelLarge: heavy(text.labelLarge, FontWeight.w700),
        bodyLarge: heavy(text.bodyLarge, FontWeight.w500),
        bodyMedium: heavy(text.bodyMedium, FontWeight.w500),
      ),
      cardTheme: t.cardTheme.copyWith(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cardRadius - 2),
          side: BorderSide(
            color: brightness == Brightness.dark ? p.border : p.text,
            width: 1.6,
          ),
        ),
      ),
      // Rows in an outlined card are told apart by spacing alone.
      dividerTheme: t.dividerTheme.copyWith(color: Colors.transparent),
    );
  }

  static ThemeData of(Palette p, {AppFont font = AppFont.fallback}) {
    final family = font.family;
    final isDark = p.brightness == Brightness.dark;
    final scheme = ColorScheme(
      brightness: p.brightness,
      primary: p.primary,
      onPrimary: p.onPrimary,
      secondary: p.accent,
      onSecondary: Colors.white,
      error: const Color(0xFFDC2626),
      onError: Colors.white,
      surface: p.surface,
      onSurface: p.text,
      surfaceContainerHighest: p.track,
      surfaceContainerHigh: p.surfaceHigh,
      surfaceContainer: p.surfaceHigh,
      onSurfaceVariant: p.textMuted,
      outline: p.border,
      outlineVariant: p.border,
    );
    final base = ThemeData(
      useMaterial3: true,
      brightness: p.brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: p.bg,
      splashFactory: InkSparkle.splashFactory,
      // The typeface picked in Settings (bundled: the app is offline).
      fontFamily: family,
    );
    final text = base.textTheme.apply(bodyColor: p.text, displayColor: p.text);
    final controlShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(controlRadius),
    );

    return base.copyWith(
      extensions: const [AppSurface.solid],
      textTheme: text.copyWith(
        displaySmall: text.displaySmall?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: -1,
        ),
        headlineLarge: text.headlineLarge?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.8,
        ),
        headlineMedium: text.headlineMedium?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
        headlineSmall: text.headlineSmall?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
        titleLarge: text.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
        ),
        titleMedium: text.titleMedium?.copyWith(fontWeight: FontWeight.w600),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: p.bg,
        foregroundColor: p.text,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        systemOverlayStyle: isDark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
      ),
      cardTheme: CardThemeData(
        color: p.surfaceHigh,
        surfaceTintColor: Colors.transparent,
        elevation: isDark ? 0 : 2,
        shadowColor: Colors.black.withValues(alpha: 0.18),
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cardRadius),
          side: isDark ? BorderSide(color: p.border) : BorderSide.none,
        ),
      ),
      dividerTheme: DividerThemeData(color: p.border, thickness: 1, space: 1),
      listTileTheme: ListTileThemeData(
        iconColor: p.textMuted,
        textColor: p.text,
        shape: controlShape,
      ),
      // Capsule buttons, bold labels, a soft glow under the main one.
      filledButtonTheme: FilledButtonThemeData(
        style:
            FilledButton.styleFrom(
              backgroundColor: p.accent,
              foregroundColor: Colors.white,
              minimumSize: const Size(64, 54),
              shape: const StadiumBorder(),
              elevation: 0,
              shadowColor: p.accent.withValues(alpha: 0.45),
              padding: const EdgeInsets.symmetric(horizontal: 22),
              textStyle: TextStyle(
                fontFamily: family,
                fontWeight: FontWeight.w700,
                fontSize: 16,
                letterSpacing: -0.1,
              ),
            ).copyWith(
              elevation: WidgetStateProperty.resolveWith(
                (states) => states.contains(WidgetState.pressed) ? 1 : 4,
              ),
            ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(64, 54),
          shape: const StadiumBorder(),
          foregroundColor: p.text,
          side: BorderSide(color: p.border, width: 1.2),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          textStyle: TextStyle(
            fontFamily: family,
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: p.accent,
          shape: const StadiumBorder(),
          textStyle: TextStyle(fontFamily: family, fontWeight: FontWeight.w700),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: p.accent,
        foregroundColor: Colors.white,
        elevation: 3,
        shape: controlShape,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: p.track,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: p.accent, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: p.surfaceHigh,
        selectedColor: p.accent.withValues(alpha: 0.18),
        checkmarkColor: p.accent,
        labelStyle: TextStyle(
          fontFamily: family,
          color: p.text,
          fontWeight: FontWeight.w500,
        ),
        side: BorderSide(color: p.border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: p.surfaceHigh,
        surfaceTintColor: Colors.transparent,
        elevation: 8,
        shadowColor: Colors.black.withValues(alpha: 0.2),
        indicatorColor: p.accent.withValues(alpha: 0.2),
        indicatorShape: const StadiumBorder(),
        height: 70,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? p.accent
                : p.textMuted,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            fontFamily: family,
            fontSize: 12,
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w600
                : FontWeight.w500,
            color: states.contains(WidgetState.selected) ? p.text : p.textMuted,
          ),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? Colors.white
              : p.textMuted,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) =>
              states.contains(WidgetState.selected) ? p.accent : p.track,
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: p.accent,
        linearTrackColor: p.track,
        circularTrackColor: p.track,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: p.surfaceHigh,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(cardRadius)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: p.surfaceHigh,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cardRadius),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        // Above the FITNS button in the corner, not over it.
        insetPadding: const EdgeInsets.fromLTRB(16, 8, 16, 90),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(controlRadius),
        ),
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }
}

/// Glass's overrides, modelled on iOS (and XPENC's Glass): frosted cards
/// with a hairline edge, capsule buttons, dense frosted sheets and menus,
/// glass back buttons, iOS page transitions with swipe-back, no ripple.
ThemeData _liquidGlass(ThemeData t, Palette p, GlassBackdrop backdrop) {
  final tone = backdrop.tone;
  const stadium = StadiumBorder();
  final scheme = t.colorScheme.copyWith(
    // Material paints menus, pickers and dropdowns with these, over content
    // and with nothing blurred behind — so they stay near-opaque.
    surfaceContainerLowest: tone.solidFrost,
    surfaceContainerLow: tone.solidFrost,
    surfaceContainer: tone.solidFrost,
    surfaceContainerHigh: tone.solidFrost,
    outline: tone.separator,
    outlineVariant: tone.separator,
  );
  return t.copyWith(
    colorScheme: scheme,
    extensions: [AppSurface(glass: true, backdrop: backdrop)],
    // The wallpaper shows through every page (see [PageBackdrop]).
    scaffoldBackgroundColor: Colors.transparent,
    canvasColor: tone.solidFrost,
    splashFactory: NoSplash.splashFactory,
    highlightColor: tone.isDark
        ? const Color(0x1FFFFFFF)
        : const Color(0x14000000),
    // Clear over the wallpaper; once the page scrolls beneath, solid frost
    // — nothing ghosting through behind the title. (Tab pages draw their
    // own glass header instead: see AppPage.)
    appBarTheme: t.appBarTheme.copyWith(
      backgroundColor: WidgetStateColor.resolveWith(
        (states) => states.contains(WidgetState.scrolledUnder)
            ? Color.alphaBlend(tone.floating, backdrop.base)
            : Colors.transparent,
      ),
    ),
    cardTheme: t.cardTheme.copyWith(
      color: tone.frostHigh,
      elevation: 0,
      shape: RoundedSuperellipseBorder(
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        side: BorderSide(color: tone.edge, width: 0.5),
      ),
    ),
    dividerTheme: DividerThemeData(
      color: tone.separator,
      thickness: 0.5,
      space: 1,
    ),
    chipTheme: t.chipTheme.copyWith(
      backgroundColor: tone.fill,
      side: BorderSide.none,
    ),
    inputDecorationTheme: t.inputDecorationTheme.copyWith(fillColor: tone.fill),
    filledButtonTheme: FilledButtonThemeData(
      style: t.filledButtonTheme.style?.copyWith(
        shape: const WidgetStatePropertyAll(stadium),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: t.outlinedButtonTheme.style?.copyWith(
        shape: const WidgetStatePropertyAll(stadium),
        side: WidgetStatePropertyAll(BorderSide(color: tone.edge)),
        backgroundColor: WidgetStatePropertyAll(tone.fill),
      ),
    ),
    floatingActionButtonTheme: t.floatingActionButtonTheme.copyWith(
      shape: stadium,
    ),
    // Sheets and dialogs are solid: frosted, the page behind showed
    // through their text.
    bottomSheetTheme: t.bottomSheetTheme.copyWith(
      backgroundColor: Color.alphaBlend(tone.floating, backdrop.base),
      modalBackgroundColor: Color.alphaBlend(tone.floating, backdrop.base),
      modalBarrierColor: tone.barrier,
    ),
    dialogTheme: t.dialogTheme.copyWith(
      backgroundColor: Color.alphaBlend(tone.floating, backdrop.base),
      barrierColor: tone.barrier,
    ),
    popupMenuTheme: PopupMenuThemeData(color: tone.solidFrost),
    datePickerTheme: DatePickerThemeData(
      backgroundColor: tone.solidFrost,
      surfaceTintColor: Colors.transparent,
    ),
    timePickerTheme: TimePickerThemeData(backgroundColor: tone.solidFrost),
    snackBarTheme: t.snackBarTheme.copyWith(
      backgroundColor: tone.floating,
      contentTextStyle: TextStyle(color: p.text),
      shape: stadium,
    ),
    progressIndicatorTheme: t.progressIndicatorTheme.copyWith(
      linearTrackColor: tone.track,
      circularTrackColor: tone.track,
    ),
    // iOS's slide, with swipe-back, on every platform.
    // iOS's slide, with swipe-back, on every platform — each page on its
    // own slice of the wallpaper, so a page sliding in stays opaque.
    pageTransitionsTheme: PageTransitionsTheme(
      builders: {
        for (final platform in TargetPlatform.values)
          platform: const _BackdropTransitionsBuilder(
            CupertinoPageTransitionsBuilder(),
          ),
      },
    ),
    actionIconTheme: ActionIconThemeData(
      backButtonIconBuilder: (_) =>
          const GlassNavGlyph(Icons.arrow_back_ios_new_rounded),
      closeButtonIconBuilder: (_) => const GlassNavGlyph(Icons.close_rounded),
    ),
  );
}

/// Paints the Glass wallpaper behind a page — the stand-in for
/// `scaffoldBackgroundColor`, which Glass leaves clear.
class PageBackdrop extends StatelessWidget {
  const PageBackdrop({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final backdrop = AppSurface.of(context).backdrop;
    if (backdrop == null) return child;
    // The RepaintBoundary keeps content changes from repainting the
    // wallpaper.
    return GlassWallpaper(
      backdrop: backdrop,
      child: RepaintBoundary(child: child),
    );
  }
}

/// [inner]'s transition, around a page that carries its own backdrop — so
/// clear Glass scaffolds stay opaque as whole routes.
class _BackdropTransitionsBuilder extends PageTransitionsBuilder {
  const _BackdropTransitionsBuilder(this.inner);

  final PageTransitionsBuilder inner;

  @override
  DelegatedTransitionBuilder? get delegatedTransition =>
      inner.delegatedTransition;

  @override
  Duration get transitionDuration => inner.transitionDuration;

  @override
  Duration get reverseTransitionDuration => inner.reverseTransitionDuration;

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => _WallpaperFollows(
    animation: animation,
    secondaryAnimation: secondaryAnimation,
    child: inner.buildTransitions(
      route,
      context,
      animation,
      secondaryAnimation,
      PageBackdrop(child: child),
    ),
  );
}

/// Repaints the wallpapers on every frame of a route transition, and once
/// it settles. Layers that only shift keep the wallpaper slice they were
/// painted with; without this, a page that slid in (or the one beneath,
/// sliding aside) kept a slice from mid-slide — black down one side.
class _WallpaperFollows extends StatefulWidget {
  const _WallpaperFollows({
    required this.animation,
    required this.secondaryAnimation,
    required this.child,
  });

  final Animation<double> animation;
  final Animation<double> secondaryAnimation;
  final Widget child;

  @override
  State<_WallpaperFollows> createState() => _WallpaperFollowsState();
}

class _WallpaperFollowsState extends State<_WallpaperFollows> {
  @override
  void initState() {
    super.initState();
    _listen(widget.animation, widget.secondaryAnimation);
  }

  @override
  void didUpdateWidget(_WallpaperFollows old) {
    super.didUpdateWidget(old);
    if (old.animation != widget.animation ||
        old.secondaryAnimation != widget.secondaryAnimation) {
      _forget(old.animation, old.secondaryAnimation);
      _listen(widget.animation, widget.secondaryAnimation);
    }
  }

  @override
  void dispose() {
    _forget(widget.animation, widget.secondaryAnimation);
    // The page beneath is uncovered as this one goes.
    GlassWallpaper.moved();
    super.dispose();
  }

  void _listen(Animation<double> a, Animation<double> b) {
    a.addListener(GlassWallpaper.moved);
    b.addListener(GlassWallpaper.moved);
    a.addStatusListener(_settled);
    b.addStatusListener(_settled);
  }

  void _forget(Animation<double> a, Animation<double> b) {
    a.removeListener(GlassWallpaper.moved);
    b.removeListener(GlassWallpaper.moved);
    a.removeStatusListener(_settled);
    b.removeStatusListener(_settled);
  }

  /// Once a transition ends, after its last frame's layout.
  void _settled(AnimationStatus status) {
    if (status.isAnimating) return;
    WidgetsBinding.instance.addPostFrameCallback((_) => GlassWallpaper.moved());
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

extension FitnsColors on ThemeData {
  Color get accent => colorScheme.secondary;

  /// The hero gradient: FITNS orange into a deeper red-orange.
  LinearGradient get accentGradient => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accent, Color.lerp(accent, const Color(0xFFB91C1C), 0.55)!],
  );
  Color get muted => colorScheme.onSurfaceVariant;
  Color get track => colorScheme.surfaceContainerHighest;
}
