import 'package:fitns/core/theme/app_theme.dart';
import 'package:fitns/core/theme/look.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Classic keeps the names older versions stored', () {
    for (final (raw, mode) in [
      ('light', LookMode.light),
      ('dark', LookMode.dark),
      ('system', LookMode.system),
      (null, LookMode.light),
    ]) {
      final look = parseLook(raw);
      expect(look.style, ThemeStyle.classic);
      expect(look.mode, mode);
      if (raw != null) expect(lookName(look), raw);
    }
  });

  test('Noir and Glass read back as stored', () {
    for (final raw in ['noir:light', 'noir:dark', 'noir:system', 'glass']) {
      expect(lookName(parseLook(raw)), raw);
    }
    expect(lookLabel(parseLook('noir:dark')), 'Noir · Dark');
    expect(lookLabel(parseLook('glass')), 'Glass');
  });

  test('the themes taken out become Classic in their own brightness', () {
    expect(parseLook('midnight'), (
      style: ThemeStyle.classic,
      mode: LookMode.dark,
    ));
    expect(parseLook('forest').mode, LookMode.dark);
    expect(parseLook('sand').mode, LookMode.light);
    expect(parseLook('rose').mode, LookMode.light);
  });

  test("Glass keeps XPENC's six wallpapers; a dropped one stays as dark", () {
    expect(GlassBackdrop.values.map((b) => b.name), [
      'aurora',
      'white',
      'black',
      'ocean',
      'sunset',
      'nebula',
    ]);
    expect(GlassBackdrop.byName('lava'), GlassBackdrop.nebula);
    expect(GlassBackdrop.byName('forest').isDark, isTrue);
    expect(GlassBackdrop.byName('gold').isDark, isFalse);
  });

  test('Noir: ink-outlined cards and its own coral', () {
    final light = AppTheme.noir(Brightness.light);
    final shape = light.cardTheme.shape! as RoundedRectangleBorder;
    expect(shape.side.width, greaterThan(1));
    expect(light.colorScheme.secondary, Palette.noirLight.accent);
    final dark = AppTheme.noir(Brightness.dark);
    expect(dark.brightness, Brightness.dark);
    expect(dark.scaffoldBackgroundColor, Palette.noirDark.bg);
    // Another accent picked in Settings takes over.
    expect(
      AppTheme.noir(
        Brightness.light,
        AccentColor.values.last,
      ).colorScheme.secondary,
      isNot(Palette.noirLight.accent),
    );
  });
}
