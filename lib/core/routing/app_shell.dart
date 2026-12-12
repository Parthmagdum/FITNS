import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/rendering.dart' show ScrollDirection;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/providers.dart';

import '../branding/fitns_logo.dart';
import '../theme/app_theme.dart';
import '../theme/glass.dart';
import 'coach_marks.dart';
import 'first_run_tips.dart';
import 'floating_tab_bar.dart';
import 'quick_add.dart';

/// The four tabs: icon, selected icon, label. In the FITNS button's menu.
const _tabs = <TabSpec>[
  (Icons.today_outlined, Icons.today, 'Today'),
  (Icons.fitness_center_outlined, Icons.fitness_center, 'Workouts'),
  (Icons.restaurant_outlined, Icons.restaurant, 'Food'),
  (Icons.monitor_weight_outlined, Icons.monitor_weight, 'Body'),
];

/// The tab bar's items: the four tabs, then Settings in its own place at the
/// end, as XPENC keeps More. Settings opens as a page over the tabs, so it
/// is never the selected one. (With the FITNS button, the tap sheet lists
/// Settings after the tabs; the gear on Today opens it too.)
const _barTabs = <TabSpec>[
  ..._tabs,
  (Icons.settings_outlined, Icons.settings, 'Settings'),
];

/// The four tabs, side by side — swipe between them — with the FITNS logo
/// button in the bottom-right corner in every theme: no tab bar. Tap the
/// button for a sheet of tabs and quick actions, or hold it and slide to
/// one; pages open by growing out of it. A running workout shows as a
/// clock on the button, and Resume workout leads its quick actions.
///
/// Or, for those who'd rather (Settings, or slide to "Tab bar" while holding
/// the button): a plain tab bar along the bottom, and no button. A long
/// press on the bar offers the button back.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  /// Choosing the current tab again returns it to its first page.
  void _select(int i) =>
      shell.goBranch(i, initialLocation: i == shell.currentIndex);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(tabBarNavProvider)) return _withTabBar(context, ref);
    final tabs = <QuickAction>[
      for (final (i, (_, selected, label)) in _tabs.indexed)
        (
          label: label,
          icon: selected,
          opensPage: true,
          run: (context, ref) async => _select(i),
        ),
    ];
    // Not a tab, but on the tap sheet after them, as in XPENC. Not in the
    // hold menu.
    final sheetPages = <QuickAction>[
      (
        label: 'Settings',
        icon: Icons.settings,
        opensPage: true,
        run: (context, ref) async => GoRouter.of(context).push('/settings'),
      ),
    ];
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: shell),
          // Only the button: a running workout shows as a clock on it, so
          // nothing else sits along the bottom over the page.
          Positioned(
            right: 0,
            bottom: 0,
            child: SafeArea(
              top: false,
              left: false,
              minimum: const EdgeInsets.fromLTRB(0, 0, 16, 16),
              child: Padding(
                padding: EdgeInsets.only(
                  bottom: ref.watch(navExtraInsetProvider),
                ),
                // Pops in: on opening, and after the tab bar turned into it.
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 1),
                  duration: const Duration(milliseconds: 480),
                  curve: Curves.easeOutBack,
                  builder: (context, v, child) => Transform.scale(
                    scale: 0.7 + 0.3 * v,
                    child: Opacity(opacity: v.clamp(0.0, 1.0), child: child),
                  ),
                  child: QuickAddButton(
                    glass: AppSurface.isGlass(context),
                    tabs: tabs,
                    sheetPages: sheetPages,
                    currentTab: shell.currentIndex,
                  ),
                ),
              ),
            ),
          ),
          // Hints in place until each thing is done once: swipe, hold.
          const Positioned.fill(child: CoachMarks()),
          // Once, after the setup guide: how to get around (swipe, tap and
          // hold the button), animated.
          Positioned.fill(
            child: Consumer(
              builder: (context, ref, _) {
                final s = ref.watch(settingsProvider).valueOrNull;
                if (s == null || !s.setupDone || s.tipsSeen) {
                  return const SizedBox.shrink();
                }
                return const FirstRunTips();
              },
            ),
          ),
        ],
      ),
    );
  }
}

extension on AppShell {
  /// A tab, or Settings at the bar's end, which opens over the tabs.
  void _selectBar(BuildContext context, int i) =>
      i < _tabs.length ? _select(i) : GoRouter.of(context).push('/settings');

  /// The tabs with a tab bar along the bottom instead of the FITNS button:
  /// a capsule floating over the page (XPENC's), or Material's bar.
  Widget _withTabBar(BuildContext context, WidgetRef ref) {
    final floating = ref.watch(floatingTabBarProvider);
    final labels = ref.watch(tabLabelsProvider);
    final extra = ref.watch(navExtraInsetProvider);
    final Widget bar = floating
        ? FloatingTabBar(
            tabs: _barTabs,
            selected: shell.currentIndex,
            onSelect: (i) => _selectBar(context, i),
            showLabels: labels,
            extraBottom: extra,
          )
        : Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              NavigationBar(
                // A little slimmer than Material's 80.
                height: labels ? 64 : 56,
                labelBehavior: labels
                    ? NavigationDestinationLabelBehavior.alwaysShow
                    : NavigationDestinationLabelBehavior.alwaysHide,
                selectedIndex: shell.currentIndex,
                onDestinationSelected: (i) => _selectBar(context, i),
                destinations: [
                  for (final (i, (icon, selected, label)) in _barTabs.indexed)
                    NavigationDestination(
                      key: Key('tab-$i'),
                      icon: Icon(icon),
                      selectedIcon: Icon(selected),
                      label: label,
                    ),
                ],
              ),
              if (extra > 0)
                ColoredBox(
                  color:
                      Theme.of(context).navigationBarTheme.backgroundColor ??
                      Theme.of(context).colorScheme.surfaceContainer,
                  child: SizedBox(height: extra, width: double.infinity),
                ),
            ],
          );
    return Scaffold(
      // The floating bar sits over the page, which scrolls on beneath it.
      extendBody: floating,
      body: Stack(
        children: [
          Positioned.fill(child: shell),
          const Positioned.fill(child: CoachMarks()),
          Positioned.fill(
            child: Consumer(
              builder: (context, ref, _) {
                final s = ref.watch(settingsProvider).valueOrNull;
                if (s == null || !s.setupDone || s.tipsSeen) {
                  return const SizedBox.shrink();
                }
                return const FirstRunTips();
              },
            ),
          ),
        ],
      ),
      // A long press anywhere on the bar turns it into the FITNS button.
      bottomNavigationBar: _BarToButton(
        floating: floating,
        labels: labels,
        extra: extra,
        tabCount: _barTabs.length,
        // The tabs' tooltips would take the long press.
        child: TooltipVisibility(visible: false, child: bar),
      ),
    );
  }
}

/// The tab bar, and on a long press its change into the FITNS button: the
/// bar's capsule draws itself in to the orange disc in the corner, the
/// FITNS mark comes up on it, and the button takes over right there.
class _BarToButton extends ConsumerStatefulWidget {
  const _BarToButton({
    required this.floating,
    required this.labels,
    required this.extra,
    required this.tabCount,
    required this.child,
  });

  final bool floating;
  final bool labels;
  final double extra;
  final int tabCount;
  final Widget child;

  @override
  ConsumerState<_BarToButton> createState() => _BarToButtonState();
}

class _BarToButtonState extends ConsumerState<_BarToButton>
    with SingleTickerProviderStateMixin {
  late final _morph = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 620),
  );

  Future<void> _start() async {
    if (_morph.isAnimating || _morph.value > 0) return;
    HapticFeedback.mediumImpact();
    await _morph.forward();
    if (!mounted) return;
    HapticFeedback.lightImpact();
    await setTabBarNav(ref, false);
  }

  @override
  void dispose() {
    _morph.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final safe = MediaQuery.viewPaddingOf(context).bottom;
    return GestureDetector(
      key: const Key('tab-bar'),
      onLongPress: _start,
      child: AnimatedBuilder(
        animation: _morph,
        child: widget.child,
        builder: (context, bar) {
          final t = _morph.value;
          if (t == 0) return bar!;
          final e = Curves.easeInOutCubic.transform(t);
          return Stack(
            clipBehavior: Clip.none,
            children: [
              Opacity(
                opacity: (1 - t * 4).clamp(0.0, 1.0),
                child: IgnorePointer(child: bar),
              ),
              Positioned.fill(
                child: LayoutBuilder(
                  builder: (context, box) {
                    final Rect start;
                    if (widget.floating) {
                      final h = FloatingTabBar.heightFor(labels: widget.labels);
                      final w = (box.maxWidth - 32).clamp(
                        0.0,
                        FloatingTabBar.widthFor(widget.tabCount),
                      );
                      final bottom = (safe < 10 ? 10.0 : safe) + widget.extra;
                      start = Rect.fromLTWH(
                        (box.maxWidth - w) / 2,
                        box.maxHeight - bottom - h,
                        w,
                        h,
                      );
                    } else {
                      start = Offset.zero & box.biggest;
                    }
                    const size = QuickAddButton.size;
                    final end = Rect.fromLTWH(
                      box.maxWidth - 16 - size,
                      box.maxHeight -
                          (safe < 16 ? 16.0 : safe) -
                          widget.extra -
                          size,
                      size,
                      size,
                    );
                    final rect = Rect.lerp(start, end, e)!;
                    return Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned.fromRect(
                          rect: rect,
                          child: Opacity(
                            opacity: (t * 5).clamp(0.0, 1.0),
                            child: DecoratedBox(
                              decoration: ShapeDecoration(
                                shape: const StadiumBorder(),
                                gradient: theme.accentGradient,
                                shadows: [
                                  BoxShadow(
                                    color: theme.accent.withValues(
                                      alpha: 0.4 * e,
                                    ),
                                    blurRadius: 16,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Opacity(
                                  opacity: ((t - 0.55) / 0.45).clamp(0.0, 1.0),
                                  child: Transform.rotate(
                                    angle: (1 - e) * -1.2,
                                    child: const FitnsLogo(size: 34),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// The tabs side by side: swipe left or right to move to the next one, as
/// well as choosing one from the FITNS button. Each tab keeps its place — scroll position,
/// pages opened inside it — while another is shown. A swipe that starts on
/// something that scrolls sideways itself (a row of cards) scrolls that.
///
/// Until the first swipe, the Today page peeks at the next one now and then
/// (with "Swipe to change page" below — [SwipeHint]), so the swipe is found
/// without being told.
class SwipeTabs extends ConsumerStatefulWidget {
  const SwipeTabs({super.key, required this.shell, required this.children});

  final StatefulNavigationShell shell;
  final List<Widget> children;

  @override
  ConsumerState<SwipeTabs> createState() => _SwipeTabsState();
}

class _SwipeTabsState extends ConsumerState<SwipeTabs> {
  late final _pages = PageController(initialPage: widget.shell.currentIndex)
    // Under Glass, the wallpaper holds still while the pages slide.
    ..addListener(GlassWallpaper.moved);
  Timer? _peekTimer;
  var _peeked = false;
  var _swiped = false;

  @override
  void initState() {
    super.initState();
    ref.listenManual(settingsProvider, (_, next) {
      final s = next.valueOrNull;
      if (s == null || _peeked) return;
      if (s.setupDone && s.tipsSeen && !s.swipeHintDone) {
        _peeked = true;
        _peekTimer = Timer(const Duration(milliseconds: 1400), _peek);
      }
    }, fireImmediately: true);
  }

  /// Slides the page a little toward the next and back, twice — a peek at
  /// what a swipe would show. A touch stops it.
  Future<void> _peek() async {
    final tab = widget.shell.currentIndex;
    // Another tab chosen meanwhile: stop, rather than pull back to this one.
    bool moved() => widget.shell.currentIndex != tab;
    for (var i = 0; i < 2; i++) {
      if (!mounted || !_pages.hasClients || _swiped || moved()) return;
      final position = _pages.position;
      final home = position.pixels;
      final toward = widget.shell.currentIndex < widget.children.length - 1
          ? 1
          : -1;
      await _pages.animateTo(
        home + toward * position.viewportDimension * 0.18,
        duration: const Duration(milliseconds: 420),
        curve: Curves.easeOutCubic,
      );
      if (!mounted || !_pages.hasClients || moved()) return;
      await _pages.animateTo(
        home,
        duration: const Duration(milliseconds: 520),
        curve: Curves.easeInOutCubic,
      );
      await Future<void>.delayed(const Duration(milliseconds: 350));
    }
  }

  /// A swipe by hand (not a jump or the peek — only a finger makes a
  /// user scroll): the hint has done its job.
  bool _onScroll(UserScrollNotification n) {
    if (n.depth == 0 && n.direction != ScrollDirection.idle && !_swiped) {
      _swiped = true;
      final s = ref.read(settingsProvider).valueOrNull;
      if (s != null && !s.swipeHintDone) finishHint(ref, swipe: true);
    }
    return false;
  }

  @override
  void didUpdateWidget(SwipeTabs old) {
    super.didUpdateWidget(old);
    // A tab tapped (or a link followed): go straight there, no slide past
    // the tabs in between.
    final index = widget.shell.currentIndex;
    if (_pages.hasClients && (_pages.page?.round() ?? index) != index) {
      _pages.jumpToPage(index);
    }
  }

  @override
  void dispose() {
    _peekTimer?.cancel();
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      NotificationListener<UserScrollNotification>(
        onNotification: _onScroll,
        child: PageView(
          controller: _pages,
          onPageChanged: (i) {
            if (i != widget.shell.currentIndex) widget.shell.goBranch(i);
          },
          children: [
            for (final child in widget.children) _KeepAlive(child: child),
          ],
        ),
      );
}

/// Keeps a tab built while it's swiped out of view.
class _KeepAlive extends StatefulWidget {
  const _KeepAlive({required this.child});

  final Widget child;

  @override
  State<_KeepAlive> createState() => _KeepAliveState();
}

class _KeepAliveState extends State<_KeepAlive>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}
