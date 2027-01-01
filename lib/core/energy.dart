import 'package:flutter/widgets.dart';

/// How food energy is shown: kilocalories, or kilojoules (Australia, much
/// of Europe). Stored always in kcal; this only changes what's shown.
enum EnergyUnit {
  kcal('kcal'),
  kj('kJ');

  const EnergyUnit(this.label);
  final String label;

  static EnergyUnit fromName(String? name) =>
      name == 'kj' ? EnergyUnit.kj : EnergyUnit.kcal;
}

const kjPerKcal = 4.184;

/// The unit in use, set from the settings by the app (see `app.dart`).
var energyUnit = EnergyUnit.kcal;

/// [kcal] in the unit shown.
int inEnergy(num kcal) =>
    (energyUnit == EnergyUnit.kj ? kcal * kjPerKcal : kcal).round();

/// "kcal" or "kJ".
String get energyName => energyUnit.label;

/// Changes the unit and redraws every screen, keeping where the user is.
void setEnergyUnit(EnergyUnit unit) {
  if (unit == energyUnit) return;
  energyUnit = unit;
  void rebuild(Element e) {
    e.markNeedsBuild();
    e.visitChildren(rebuild);
  }

  WidgetsBinding.instance.rootElement?.visitChildren(rebuild);
}
