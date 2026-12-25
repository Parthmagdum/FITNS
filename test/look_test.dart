import 'package:fitns/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('what older versions and the betas stored opens as the same look', () {
    for (final (stored, look) in const [
      (null, StyleChoice(AppStyle.classic, ThemeMode.light)),
      ('light', StyleChoice(AppStyle.classic, ThemeMode.light)),
      ('dark', StyleChoice(AppStyle.classic, ThemeMode.dark)),
      ('system', StyleChoice(AppStyle.classic, ThemeMode.system)),
      ('noir:light', StyleChoice(AppStyle.noir, ThemeMode.light)),
      ('noir:dark', StyleChoice(AppStyle.noir, ThemeMode.dark)),
      ('noir:system', StyleChoice(AppStyle.noir, ThemeMode.system)),
      ('glass', StyleChoice(AppStyle.glass, ThemeMode.dark)),
    ]) {
      expect(StyleChoice.parse(stored), look, reason: '$stored');
    }
  });

  test('the themes taken out become Classic in their own brightness', () {
    for (final gone in ['midnight', 'forest']) {
      expect(
        StyleChoice.parse(gone),
        const StyleChoice(AppStyle.classic, ThemeMode.dark),
      );
    }
    for (final gone in ['sand', 'rose', 'something else']) {
      expect(
        StyleChoice.parse(gone),
        const StyleChoice(AppStyle.classic, ThemeMode.light),
      );
    }
  });

  test('a look reads back as it was picked', () {
    for (final style in AppStyle.values) {
      for (final mode in ThemeMode.values) {
        final picked = StyleChoice(style, mode);
        expect(StyleChoice.parse(picked.stored), picked);
        // Glass only comes in dark.
        expect(
          picked.effectiveMode,
          style == AppStyle.glass ? ThemeMode.dark : mode,
        );
      }
    }
  });
}
