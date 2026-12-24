import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_theme.dart';
import '../theme/glass.dart';
import 'faded_art.dart';

/// A tab-level page: One UI's large title that collapses into the bar as
/// the content scrolls, over a padded list of [children].
class AppPage extends StatelessWidget {
  const AppPage({
    super.key,
    required this.title,
    required this.children,
    this.actions,
    this.floatingActionButton,
    this.floatingActionButtonLocation = FloatingActionButtonLocation.startFloat,
    this.bottom,
    this.art,
    this.artAlignment = Alignment.centerRight,
    this.expandedHeight = 164,
    this.artOpacity,
  });

  final String title;

  /// One of FITNS's illustrations (assets/art), fading into the header
  /// behind the big title; it goes as the header collapses.
  final String? art;

  /// Which part of [art] shows when it's cropped: a figure keeps its head.
  final Alignment artAlignment;

  /// The header, open: taller for a page whose art is the point.
  final double expandedHeight;

  /// How strongly [art] shows; a soft default that suits busy pictures.
  final double? artOpacity;
  final List<Widget> children;
  final List<Widget>? actions;
  final Widget? floatingActionButton;

  /// Bottom-left unless a page says otherwise: the bottom-right corner is
  /// the FITNS button's.
  final FloatingActionButtonLocation floatingActionButtonLocation;

  /// Pinned under the list, above the system bar — a primary action.
  final Widget? bottom;

  /// The big title over a tab, in the look's own type: heavy and tight.
  static TextStyle? largeTitle(ThemeData theme) =>
      theme.textTheme.headlineMedium?.copyWith(
        fontSize: _look(theme).titleSize,
        height: 1.0,
        fontWeight: _look(theme).titleWeight,
        letterSpacing: _look(theme).titleSpacing,
      );

  static AppLook _look(ThemeData theme) =>
      theme.extension<AppLook>() ?? AppLook.classic;

  @override
  Widget build(BuildContext context) {
    final glass = AppSurface.of(context).backdrop;
    // Over the floating tab bar, which the page runs on beneath: the page's
    // bottom padding includes the bar, the system's doesn't.
    final lift = math.max(
      0.0,
      MediaQuery.paddingOf(context).bottom -
          MediaQuery.viewPaddingOf(context).bottom,
    );
    return Scaffold(
      floatingActionButton: floatingActionButton == null || lift == 0
          ? floatingActionButton
          : Padding(
              padding: EdgeInsets.only(bottom: lift),
              child: floatingActionButton,
            ),
      floatingActionButtonLocation: floatingActionButtonLocation,
      bottomNavigationBar: bottom == null
          ? null
          : SafeArea(
              minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: bottom!,
            ),
      body: CustomScrollView(
        slivers: [
          // One header in every theme: the big title, shrinking into the
          // bar as the page scrolls.
          SliverAppBar(
            pinned: true,
            expandedHeight: expandedHeight,
            toolbarHeight: 64,
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            scrolledUnderElevation: 0,
            actions: actions,
            flexibleSpace: _Header(
              title: title,
              art: art,
              artAlignment: artAlignment,
              artOpacity: artOpacity,
              backdrop: glass,
              actions: actions?.length ?? 0,
              back: ModalRoute.of(context)?.impliesAppBarDismissal ?? false,
            ),
          ),
          SliverPadding(
            // Clear of the FAB and of the FITNS button in the corner.
            padding: EdgeInsets.fromLTRB(
              16,
              4,
              16,
              96 + MediaQuery.paddingOf(context).bottom,
            ),
            sliver: SliverList.list(
              children: [
                for (final (i, child) in children.indexed)
                  _Entrance(index: i, child: child),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A tab page's header: the big title with an orange full stop, which
/// rises into place when the page opens, springs when tapped (and takes
/// the page back to the top), and shrinks into the bar as the page
/// scrolls. Under Glass the wallpaper shows behind it, frosting as it
/// collapses; elsewhere the page's own colour.
class _Header extends StatefulWidget {
  const _Header({
    required this.title,
    this.art,
    this.artAlignment = Alignment.centerRight,
    this.artOpacity,
    required this.backdrop,
    required this.actions,
    required this.back,
  });

  final String title;
  final String? art;
  final Alignment artAlignment;
  final double? artOpacity;
  final GlassBackdrop? backdrop;
  final int actions;

  /// A back button in the bar: the collapsed title moves clear of it.
  final bool back;

  @override
  State<_Header> createState() => _HeaderState();
}

class _HeaderState extends State<_Header> with TickerProviderStateMixin {
  late final _enter = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
  )..forward();
  late final _poke = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 520),
  );

  void _tap() {
    HapticFeedback.selectionClick();
    _poke.forward(from: 0);
    final position = Scrollable.maybeOf(context)?.position;
    if (position != null && position.pixels > 0) {
      position.animateTo(
        0,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  void dispose() {
    _enter.dispose();
    _poke.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final backdrop = widget.backdrop;
    final settings = context
        .dependOnInheritedWidgetOfExactType<FlexibleSpaceBarSettings>();
    final span = settings == null
        ? 0.0
        : settings.maxExtent - settings.minExtent;
    // 1 open, 0 collapsed into the bar.
    final t = settings == null || span <= 0
        ? 1.0
        : ((settings.currentExtent - settings.minExtent) / span).clamp(
            0.0,
            1.0,
          );
    final big = AppPage.largeTitle(theme);
    final size = lerpDouble(21, big?.fontSize ?? 46, t)!;
    final separator = backdrop?.tone.separator ?? theme.dividerColor;
    final Widget background;
    if (backdrop != null) {
      final tone = backdrop.tone;
      final veil = tone.isDark
          ? Colors.black.withValues(alpha: 0.28 * (1 - t))
          : Colors.white.withValues(alpha: 0.45 * (1 - t));
      background = GlassWallpaper(
        backdrop: backdrop,
        child: ColoredBox(color: veil),
      );
    } else {
      background = ColoredBox(
        color: Color.lerp(
          theme.colorScheme.surfaceContainer,
          theme.scaffoldBackgroundColor,
          t,
        )!,
      );
    }
    final title = AnimatedBuilder(
      animation: Listenable.merge([_enter, _poke]),
      builder: (context, _) {
        final e = Curves.easeOutCubic.transform(_enter.value);
        final dot = Curves.elasticOut.transform(
          const Interval(0.45, 1).transform(_enter.value),
        );
        // A spring: up, a little past, settle.
        final p = _poke.value == 0
            ? 0.0
            : math.sin(math.pi * 2 * _poke.value) * (1 - _poke.value) * 0.08;
        return Opacity(
          opacity: e,
          child: Transform.translate(
            offset: Offset(0, (1 - e) * 22),
            child: Transform.scale(
              scale: 1 + p,
              alignment: Alignment.bottomLeft,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Flexible(
                    child: Text(
                      widget.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: big?.copyWith(
                        fontSize: size,
                        letterSpacing: lerpDouble(-0.4, big.letterSpacing, t),
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                  // The full stop, in the accent: it pops in last.
                  Padding(
                    padding: EdgeInsets.only(
                      left: size * 0.06,
                      bottom: size * 0.16,
                    ),
                    child: Transform.scale(
                      scale: dot,
                      child: Container(
                        width: size * 0.2,
                        height: size * 0.2,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: theme.accentGradient,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
    return Stack(
      fit: StackFit.expand,
      children: [
        background,
        if (widget.art != null && t > 0)
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            width: math.min(MediaQuery.sizeOf(context).width * 0.66, 340),
            child: Opacity(
              opacity: t,
              child: FadedArt(
                widget.art!,
                key: const Key('page-art'),
                opacity:
                    widget.artOpacity ??
                    (theme.brightness == Brightness.dark ? 0.42 : 0.5),
                fadeTo: 0.75,
                alignment: widget.artAlignment,
              ),
            ),
          ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: 0.5,
          child: ColoredBox(
            color: separator.withValues(alpha: separator.a * (1 - t)),
          ),
        ),
        Positioned(
          left: 20 + (widget.back ? 48.0 * (1 - t) : 0),
          right: 16 + 48.0 * widget.actions * (1 - t),
          // Collapsed: centred in the 64-point bar.
          bottom: lerpDouble((64 - size * 1.1) / 2, 16, t),
          child: Align(
            alignment: Alignment.bottomLeft,
            child: GestureDetector(
              key: const Key('page-title'),
              behavior: HitTestBehavior.opaque,
              onTap: _tap,
              child: title,
            ),
          ),
        ),
      ],
    );
  }
}

/// A page's cards coming in one after another the first time it shows:
/// up a little and in from clear.
class _Entrance extends StatefulWidget {
  const _Entrance({required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  State<_Entrance> createState() => _EntranceState();
}

class _EntranceState extends State<_Entrance>
    with SingleTickerProviderStateMixin {
  late final _in = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 460),
  );
  Timer? _wait;

  @override
  void initState() {
    super.initState();
    final delay = 40 * math.min<int>(widget.index, 8);
    if (delay == 0) {
      _in.forward();
    } else {
      _wait = Timer(Duration(milliseconds: delay), () {
        if (mounted) _in.forward();
      });
    }
  }

  @override
  void dispose() {
    _wait?.cancel();
    _in.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Classic doesn't make you wait for its cards.
    if (AppLook.of(context).brisk) return widget.child;
    return AnimatedBuilder(
      animation: _in,
      child: widget.child,
      builder: (context, child) {
        if (_in.isCompleted) return child!;
        final e = Curves.easeOutCubic.transform(_in.value);
        return Opacity(
          opacity: e,
          child: Transform.translate(
            offset: Offset(0, (1 - e) * 18),
            child: child,
          ),
        );
      },
    );
  }
}

/// A white button for a [HeroCard] or a photo. Dark words rather than the
/// accent's: an orange or yellow one can't be read on white.
ButtonStyle whiteButton({Size? minimumSize}) => FilledButton.styleFrom(
  backgroundColor: Colors.white,
  foregroundColor: const Color(0xFF17131C),
  minimumSize: minimumSize,
);

/// The bold card for the one thing a screen is about — starting a workout,
/// the day's headline — on the look's own wash ([FitnsColors.heroGradient]).
class HeroCard extends StatelessWidget {
  const HeroCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(20),
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final radius = BorderRadius.circular(AppLook.of(context).cardRadius);
    return PressScale(
      enabled: onTap != null,
      child: _hero(theme, AppLook.of(context), radius),
    );
  }

  Widget _hero(ThemeData theme, AppLook look, BorderRadius radius) {
    final glow = look.style == AppStyle.glass;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: theme.heroGradient,
        // On a dark page the dark card needs an edge to stand off it.
        border: !glow && theme.brightness == Brightness.dark
            ? Border.all(
                color: theme.cardTheme.shape is OutlinedBorder
                    ? (theme.cardTheme.shape! as OutlinedBorder).side.color
                    : theme.dividerColor,
                width: look.borderWidth,
              )
            : null,
        boxShadow: [
          if (glow)
            BoxShadow(
              color: theme.accent.withValues(alpha: 0.28),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
        ],
      ),
      child: Material(
        type: MaterialType.transparency,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: padding,
            child: DefaultTextStyle.merge(
              style: const TextStyle(color: Colors.white),
              child: IconTheme.merge(
                data: const IconThemeData(color: Colors.white),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A raised card with the standard inner padding.
class SectionCard extends StatelessWidget {
  const SectionCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(20),
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final content = InkWell(
      onTap: onTap,
      child: Padding(padding: padding, child: child),
    );
    if (AppSurface.isGlass(context)) {
      // Glass: a frosted pane lit along its top edge (XPENC's GlassPane).
      return PressScale(
        enabled: onTap != null,
        child: GlassPane(
          borderRadius: BorderRadius.circular(AppLook.of(context).cardRadius),
          child: Material(type: MaterialType.transparency, child: content),
        ),
      );
    }
    return PressScale(
      enabled: onTap != null,
      child: Card(clipBehavior: Clip.antiAlias, child: content),
    );
  }
}

/// A card that sinks a little under the finger and springs back — the
/// feel of pressing something real.
class PressScale extends StatefulWidget {
  const PressScale({super.key, required this.child, this.enabled = true});

  final Widget child;
  final bool enabled;

  @override
  State<PressScale> createState() => _PressScaleState();
}

class _PressScaleState extends State<PressScale> {
  var _down = false;

  void _set(bool v) {
    if (_down != v && mounted) setState(() => _down = v);
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) return widget.child;
    return Listener(
      onPointerDown: (_) => _set(true),
      onPointerUp: (_) => _set(false),
      onPointerCancel: (_) => _set(false),
      child: AnimatedScale(
        scale: _down ? 0.97 : 1,
        duration: Duration(milliseconds: _down ? 90 : 260),
        curve: _down ? Curves.easeOut : Curves.easeOutBack,
        child: widget.child,
      ),
    );
  }
}

/// The small label above a group of cards.
class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key, this.trailing});

  final String text;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 24, 4, 10),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 16,
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              color: theme.accent,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

/// What an empty list shows instead: an icon, one line, maybe an action.
class EmptyHint extends StatelessWidget {
  const EmptyHint({
    super.key,
    required this.icon,
    required this.message,
    this.action,
  });

  final IconData icon;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: theme.accent.withValues(alpha: 0.12),
            ),
            child: Icon(icon, size: 34, color: theme.accent),
          ),
          const SizedBox(height: 14),
          Text(
            message,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.muted),
          ),
          if (action != null) ...[const SizedBox(height: 12), action!],
        ],
      ),
    );
  }
}

/// Rebuilds once a second with the current time — running clocks.
class TickerBuilder extends StatefulWidget {
  const TickerBuilder({super.key, required this.builder});

  final Widget Function(BuildContext context, DateTime now) builder;

  @override
  State<TickerBuilder> createState() => _TickerBuilderState();
}

class _TickerBuilderState extends State<TickerBuilder> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => setState(() {}));
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, DateTime.now());
}

/// A small label-over-value figure: `Duration / 52m`.
class StatTile extends StatelessWidget {
  const StatTile({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelMedium?.copyWith(color: theme.muted),
        ),
        const SizedBox(height: 2),
        Text(value, style: theme.textTheme.titleMedium),
      ],
    );
  }
}

/// Asks for one line of text. Resolves to null when cancelled.
Future<String?> promptText(
  BuildContext context, {
  required String title,
  String initial = '',
  String? hint,
  String? suffix,
  TextInputType? keyboardType,
  int? maxLength,
  String action = 'Save',
}) => showDialog<String>(
  context: context,
  builder: (_) => _TextPromptDialog(
    title: title,
    initial: initial,
    hint: hint,
    suffix: suffix,
    keyboardType: keyboardType,
    maxLength: maxLength,
    action: action,
  ),
);

/// Owns its controller, so it is disposed after the closing animation rather
/// than while the field is still on screen.
class _TextPromptDialog extends StatefulWidget {
  const _TextPromptDialog({
    required this.title,
    required this.initial,
    required this.hint,
    required this.suffix,
    required this.keyboardType,
    required this.maxLength,
    required this.action,
  });

  final String title;
  final String initial;
  final String? hint;
  final String? suffix;
  final TextInputType? keyboardType;
  final int? maxLength;
  final String action;

  @override
  State<_TextPromptDialog> createState() => _TextPromptDialogState();
}

class _TextPromptDialogState extends State<_TextPromptDialog> {
  late final _controller = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: TextField(
        controller: _controller,
        autofocus: true,
        keyboardType: widget.keyboardType,
        maxLength: widget.maxLength,
        textCapitalization: TextCapitalization.sentences,
        decoration: InputDecoration(
          hintText: widget.hint,
          suffixText: widget.suffix,
        ),
        onSubmitted: (value) => Navigator.pop(context, value),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, _controller.text),
          child: Text(widget.action),
        ),
      ],
    );
  }
}

/// A yes/no question. Resolves to false when dismissed.
Future<bool> confirm(
  BuildContext context, {
  required String title,
  String? message,
  required String action,
  bool destructive = false,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: message == null ? null : Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Cancel'),
        ),
        TextButton(
          style: destructive
              ? TextButton.styleFrom(
                  foregroundColor: Theme.of(context).colorScheme.error,
                )
              : null,
          onPressed: () => Navigator.pop(context, true),
          child: Text(action),
        ),
      ],
    ),
  );
  return result ?? false;
}

/// "Removed …" with an Undo button. Takes the messenger rather than a
/// context, so it can be grabbed before a sheet or page closes.
void showUndo(
  ScaffoldMessengerState messenger,
  String message,
  Future<void> Function() undo,
) {
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        action: SnackBarAction(label: 'Undo', onPressed: undo),
      ),
    );
}

/// A calendar to jump straight to a day, up to [last] (usually today).
Future<DateTime?> pickDay(
  BuildContext context, {
  required DateTime initial,
  required DateTime last,
}) async {
  final picked = await showDatePicker(
    context: context,
    initialDate: initial.isAfter(last) ? last : initial,
    firstDate: DateTime(2000),
    lastDate: last,
  );
  return picked == null
      ? null
      : DateTime(picked.year, picked.month, picked.day);
}

/// The middle of a ‹ day › switcher: the label, tappable to pick a day.
class DayLabelButton extends StatelessWidget {
  const DayLabelButton({super.key, required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(foregroundColor: theme.colorScheme.onSurface),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleMedium,
            ),
          ),
          const SizedBox(width: 4),
          Icon(Icons.calendar_month_outlined, size: 18, color: theme.muted),
        ],
      ),
    );
  }
}
