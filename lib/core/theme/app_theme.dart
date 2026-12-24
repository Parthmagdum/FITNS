import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'accent.dart';
import 'app_font.dart';
import 'app_style.dart';
import 'glass.dart';

export 'accent.dart';
export 'app_font.dart';
export 'app_style.dart';
export 'glass.dart' show AppSurface;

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

  /// This palette with [accent] — its shade for this brightness. Orange is
  /// FITNS's own and leaves each look its own shade of it. Noir's dark
  /// buttons are the accent, so they follow.
  Palette withAccent(AccentColor accent) {
    if (accent == AccentColor.fallback) return this;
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
      primary: primary == this.accent ? a : primary,
      onPrimary: onPrimary,
    );
  }

  static const light = Palette(
    brightness: Brightness.light,
    bg: Color(0xFFF2F2F5),
    surface: Color(0xFFF2F2F5),
    surfaceHigh: Color(0xFFFFFFFF),
    track: Color(0xFFE5E5EA),
    border: Color(0xFFDBDBE1),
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

  /// Glass: XPENC's Liquid Glass, iOS's dark label colours, FITNS orange.
  /// Cards and sheets take their colours from [GlassTone].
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

  /// Noir on paper: warm cream, ink outlines, burnt coral.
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

  /// Noir at night: aubergine black lit by orange.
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

  /// The palette of [style], light or dark. Glass has only the one.
  static Palette forStyle(AppStyle style, Brightness b) => switch (style) {
    AppStyle.classic => b == Brightness.dark ? dark : light,
    AppStyle.noir => b == Brightness.dark ? noirDark : noirLight,
    AppStyle.glass => glass,
  };
}

/// The three looks, XPENC's: large rounded cards, generous spacing, big
/// titles. What sets them apart besides colour is in [AppLook].
class AppTheme {
  const AppTheme._();

  /// Inter, as in XPENC — a variable font, so one file covers every
  /// weight. Bundled in assets/fonts (SIL OFL, see Inter-OFL.txt).
  static const fontFamily = 'Inter';

  static ThemeData get light => of(Palette.light);
  static ThemeData get dark => of(Palette.dark);

  /// [style] in light or dark, with the accent and font picked in Settings.
  static ThemeData styled(
    AppStyle style,
    Brightness brightness, {
    AccentColor accent = AccentColor.fallback,
    AppFont font = AppFont.fallback,
  }) => style == AppStyle.glass
      ? glass(accent, font)
      : of(
          Palette.forStyle(style, brightness).withAccent(accent),
          font: font,
          look: AppLook.byStyle(style),
        );

  /// The Liquid Glass look, after XPENC's: smoky glass on black.
  static ThemeData glass([
    AccentColor accent = AccentColor.fallback,
    AppFont font = AppFont.fallback,
  ]) {
    final p = Palette.glass.withAccent(accent);
    return _liquidGlass(of(p, font: font, look: AppLook.glass), p);
  }

  static ThemeData of(
    Palette p, {
    AppFont font = AppFont.fallback,
    AppLook look = AppLook.classic,
  }) {
    // The first font is "the look's own": Sora and Manrope under Noir.
    final own = font == AppFont.fallback;
    final family = own ? look.bodyFamily ?? font.family : font.family;
    final display = own ? look.displayFamily ?? family : family;
    final cardRadius = look.cardRadius;
    final controlRadius = look.controlRadius;
    // An ink outline is for cards and the bar; fields, chips and dividers
    // keep a hairline, or every line on the page shouts.
    final hairline = look.outlined
        ? Color.alphaBlend(p.border.withValues(alpha: 0.22), p.surfaceHigh)
        : p.border;
    final onAccent = inkOn(p.accent);
    final isDark = p.brightness == Brightness.dark;
    // Noir's bolder type: a step up for the small labels.
    final body = look.outlined ? FontWeight.w600 : FontWeight.w500;
    TextStyle? head(TextStyle? t, double extra) => t?.copyWith(
      fontFamily: display,
      fontWeight: look.headlineWeight,
      letterSpacing: look.headlineSpacing + extra,
    );
    final scheme = ColorScheme(
      brightness: p.brightness,
      primary: p.primary,
      onPrimary: p.onPrimary,
      secondary: p.accent,
      onSecondary: onAccent,
      // Lighter in the dark, or small red text can't be read.
      error: isDark ? const Color(0xFFFF6B63) : const Color(0xFFDC2626),
      onError: isDark ? const Color(0xFF2B0A08) : Colors.white,
      surface: p.surface,
      onSurface: p.text,
      surfaceContainerHighest: p.track,
      surfaceContainerHigh: p.surfaceHigh,
      surfaceContainer: p.surfaceHigh,
      onSurfaceVariant: p.textMuted,
      outline: hairline,
      outlineVariant: hairline,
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
      extensions: [AppSurface.solid, look],
      textTheme: text.copyWith(
        displaySmall: head(text.displaySmall, -0.6),
        headlineLarge: head(text.headlineLarge, -0.4),
        headlineMedium: head(text.headlineMedium, -0.1),
        headlineSmall: head(text.headlineSmall, 0.1),
        titleLarge: head(text.titleLarge, 0.2),
        titleMedium: text.titleMedium?.copyWith(
          fontWeight: look.outlined ? FontWeight.w700 : FontWeight.w600,
        ),
        // Material spaces small text out for Roboto; FITNS's fonts are wide
        // enough as they are.
        bodyLarge: _track(text.bodyLarge, 0),
        bodyMedium: text.bodyMedium?.copyWith(
          fontWeight: look.outlined ? FontWeight.w500 : FontWeight.w400,
          letterSpacing: 0,
        ),
        bodySmall: _track(text.bodySmall, 0.1),
        labelMedium: _track(text.labelMedium, 0.1),
        labelSmall: _track(text.labelSmall, 0.1),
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
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cardRadius),
          side: BorderSide(color: p.border, width: look.borderWidth),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: look.dividers ? hairline : hairline.withValues(alpha: 0.5),
        thickness: 1,
        space: 1,
      ),
      listTileTheme: ListTileThemeData(
        iconColor: p.textMuted,
        textColor: p.text,
        shape: controlShape,
      ),
      // Ink buttons, as in XPENC: the accent is kept for what's live.
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: p.primary,
          foregroundColor: p.onPrimary,
          minimumSize: const Size(64, 54),
          shape: controlShape,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 22),
          textStyle: TextStyle(
            fontFamily: family,
            fontWeight: FontWeight.w700,
            fontSize: 16,
            letterSpacing: -0.1,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(64, 54),
          shape: controlShape,
          foregroundColor: p.text,
          side: BorderSide(
            color: look.outlined ? p.border : hairline,
            width: look.outlined ? look.borderWidth : 1.2,
          ),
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
          shape: controlShape,
          textStyle: TextStyle(fontFamily: family, fontWeight: FontWeight.w700),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: p.accent,
        foregroundColor: onAccent,
        elevation: 3,
        shape: controlShape,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: p.track,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(controlRadius),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(controlRadius),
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
          fontWeight: body,
        ),
        side: BorderSide(color: hairline),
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
        shape: RoundedRectangleBorder(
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
      pageTransitionsTheme: PageTransitionsTheme(
        builders: {
          TargetPlatform.android: look.brisk
              ? const _BriskTransitionsBuilder()
              : const FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: const CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }
}

TextStyle? _track(TextStyle? style, double spacing) =>
    style?.copyWith(letterSpacing: spacing);

/// Glass's overrides, modelled on iOS (and XPENC's Glass): frosted cards
/// with a hairline edge, capsule buttons, dense frosted sheets and menus,
/// glass back buttons, iOS page transitions with swipe-back, no ripple.
ThemeData _liquidGlass(ThemeData t, Palette p) {
  const stadium = StadiumBorder();
  final sheet = Color.alphaBlend(GlassTone.floating, GlassTone.page);
  final text = t.textTheme;
  final scheme = t.colorScheme.copyWith(
    // Material paints menus, pickers and dropdowns with these, over content
    // and with nothing blurred behind — so they stay near-opaque.
    surfaceContainerLowest: GlassTone.solidFrost,
    surfaceContainerLow: GlassTone.solidFrost,
    surfaceContainer: GlassTone.solidFrost,
    surfaceContainerHigh: GlassTone.solidFrost,
    outline: GlassTone.separator,
    outlineVariant: GlassTone.separator,
  );
  return t.copyWith(
    colorScheme: scheme,
    extensions: const [AppSurface(glass: true), AppLook.glass],
    // Set as tightly as iOS sets SF.
    textTheme: text.copyWith(
      displayLarge: _track(text.displayLarge, -1.2),
      displayMedium: _track(text.displayMedium, -1.0),
      displaySmall: _track(text.displaySmall, -0.9),
      headlineLarge: _track(text.headlineLarge, -0.8),
      headlineMedium: _track(text.headlineMedium, -0.7),
      headlineSmall: _track(text.headlineSmall, -0.6),
      titleLarge: _track(text.titleLarge, -0.45),
      titleMedium: _track(text.titleMedium, -0.3),
      titleSmall: _track(text.titleSmall, -0.2),
      bodyLarge: _track(text.bodyLarge, -0.25),
      bodyMedium: _track(text.bodyMedium, -0.15),
      bodySmall: _track(text.bodySmall, -0.05),
      labelLarge: _track(text.labelLarge, -0.15),
    ),
    scaffoldBackgroundColor: GlassTone.page,
    canvasColor: GlassTone.solidFrost,
    splashFactory: NoSplash.splashFactory,
    highlightColor: const Color(0x1FFFFFFF),
    // Black until the page scrolls beneath, then solid frost — nothing
    // ghosting through behind the title. (Tab pages draw their own header
    // instead: see AppPage.)
    appBarTheme: t.appBarTheme.copyWith(
      centerTitle: true,
      titleTextStyle: t.textTheme.titleMedium?.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
      ),
      backgroundColor: WidgetStateColor.resolveWith(
        (states) =>
            states.contains(WidgetState.scrolledUnder) ? sheet : GlassTone.page,
      ),
    ),
    cardTheme: t.cardTheme.copyWith(
      color: GlassTone.frostHigh,
      elevation: 0,
      shape: RoundedSuperellipseBorder(
        borderRadius: BorderRadius.circular(AppLook.glass.cardRadius),
        side: BorderSide(color: GlassTone.edge, width: 0.5),
      ),
    ),
    dividerTheme: DividerThemeData(
      color: GlassTone.separator,
      thickness: 0.5,
      space: 1,
    ),
    chipTheme: t.chipTheme.copyWith(
      backgroundColor: GlassTone.fill,
      side: BorderSide.none,
    ),
    inputDecorationTheme: t.inputDecorationTheme.copyWith(
      fillColor: GlassTone.fill,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: t.filledButtonTheme.style?.copyWith(
        shape: const WidgetStatePropertyAll(stadium),
        backgroundColor: WidgetStatePropertyAll(p.accent),
        foregroundColor: WidgetStatePropertyAll(inkOn(p.accent)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: t.outlinedButtonTheme.style?.copyWith(
        shape: const WidgetStatePropertyAll(stadium),
        side: WidgetStatePropertyAll(BorderSide(color: GlassTone.edge)),
        backgroundColor: WidgetStatePropertyAll(GlassTone.fill),
      ),
    ),
    floatingActionButtonTheme: t.floatingActionButtonTheme.copyWith(
      shape: stadium,
    ),
    // Sheets and dialogs are solid: frosted, the page behind showed
    // through their text.
    bottomSheetTheme: t.bottomSheetTheme.copyWith(
      backgroundColor: sheet,
      modalBackgroundColor: sheet,
      modalBarrierColor: GlassTone.barrier,
    ),
    dialogTheme: t.dialogTheme.copyWith(
      backgroundColor: sheet,
      barrierColor: GlassTone.barrier,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: GlassTone.solidFrost,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    ),
    // iOS's switch: green when on, a white thumb always.
    switchTheme: SwitchThemeData(
      thumbColor: const WidgetStatePropertyAll(Colors.white),
      trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
      trackColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? const Color(0xFF30D158)
            : const Color(0x52787880),
      ),
    ),
    datePickerTheme: DatePickerThemeData(
      backgroundColor: GlassTone.solidFrost,
      surfaceTintColor: Colors.transparent,
    ),
    timePickerTheme: TimePickerThemeData(backgroundColor: GlassTone.solidFrost),
    snackBarTheme: t.snackBarTheme.copyWith(
      backgroundColor: GlassTone.floating,
      contentTextStyle: TextStyle(color: p.text),
      shape: stadium,
    ),
    progressIndicatorTheme: t.progressIndicatorTheme.copyWith(
      linearTrackColor: GlassTone.track,
      circularTrackColor: GlassTone.track,
    ),
    // iOS's slide, with swipe-back, on every platform.
    pageTransitionsTheme: PageTransitionsTheme(
      builders: {
        for (final platform in TargetPlatform.values)
          platform: const CupertinoPageTransitionsBuilder(),
      },
    ),
    actionIconTheme: ActionIconThemeData(
      backButtonIconBuilder: (_) =>
          const GlassNavGlyph(Icons.arrow_back_ios_new_rounded),
      closeButtonIconBuilder: (_) => const GlassNavGlyph(Icons.close_rounded),
    ),
  );
}

/// Classic's page push: the platform's own, at half the length.
class _BriskTransitionsBuilder extends FadeForwardsPageTransitionsBuilder {
  const _BriskTransitionsBuilder();

  @override
  Duration get transitionDuration => const Duration(milliseconds: 240);

  @override
  Duration get reverseTransitionDuration => const Duration(milliseconds: 200);
}

extension FitnsColors on ThemeData {
  Color get accent => colorScheme.secondary;

  /// The hero gradient: FITNS orange into a deeper red-orange. White reads
  /// on all of it.
  LinearGradient get accentGradient => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      accentOnWhite,
      Color.lerp(accentOnWhite, const Color(0xFFB91C1C), 0.55)!,
    ],
  );

  /// The hero card's wash: dark ink under Classic and Noir, the accent
  /// under Glass. White text reads on all three.
  LinearGradient get heroGradient {
    final colors = extension<AppLook>()?.heroColors ?? const [];
    if (colors.isEmpty) return accentGradient;
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: colors,
    );
  }

  /// Text and icons on the accent itself.
  Color get onAccent => colorScheme.onSecondary;

  /// The accent for an icon on a white button.
  Color get accentOnWhite => deepEnoughForWhite(accent);
  Color get muted => colorScheme.onSurfaceVariant;
  Color get track => colorScheme.surfaceContainerHighest;
}
