import 'package:fitns/core/energy.dart';
import 'package:fitns/features/food/nutrition.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  tearDown(() => energyUnit = EnergyUnit.kcal);

  test('kcal by default; kJ when chosen', () {
    expect(formatKcal(2000), '2,000 kcal');
    energyUnit = EnergyUnit.kj;
    expect(inEnergy(100), 418);
    expect(formatKcal(2000), '8,368 kJ');
    expect(EnergyUnit.fromName('kj'), EnergyUnit.kj);
    expect(EnergyUnit.fromName(null), EnergyUnit.kcal);
  });

  testWidgets('switching redraws what is on screen', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: Builder(builder: (_) => Text(formatKcal(500)))),
    );
    expect(find.text('500 kcal'), findsOneWidget);
    setEnergyUnit(EnergyUnit.kj);
    await tester.pump();
    expect(find.text('2,092 kJ'), findsOneWidget);
  });
}
