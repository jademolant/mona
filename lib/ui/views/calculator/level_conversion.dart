// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:intl/intl.dart';
import 'package:mona/util/decimal_separator.dart';

/// The units blood tests report hormone levels in.
enum LevelUnit {
  pgPerMl('pg/mL'),
  ngPerDl('ng/dL'),
  // ng/mL and µg/L are the same value.
  ngPerMl('ng/mL - µg/L'),
  pmolPerL('pmol/L'),
  nmolPerL('nmol/L');

  const LevelUnit(this.label);

  final String label;
}

/// The hormones the calculator converts levels of.
enum CalculatorHormone {
  estradiol(
    badge: 'E2',
    formula: 'C₁₈H₂₄O₂',
    molarMass: 272.38,
    defaultUnit: LevelUnit.pgPerMl,
  ),
  testosterone(
    badge: 'TT',
    formula: 'C₁₉H₂₈O₂',
    molarMass: 288.42,
    defaultUnit: LevelUnit.ngPerMl,
  );

  const CalculatorHormone({
    required this.badge,
    required this.formula,
    required this.molarMass,
    required this.defaultUnit,
  });

  final String badge;
  final String formula;

  /// In g/mol: what the molar units depend on.
  final double molarMass;
  final LevelUnit defaultUnit;

  /// How many pg/mL of this hormone one [unit] is.
  double pgPerMlIn(LevelUnit unit) {
    switch (unit) {
      case LevelUnit.pgPerMl:
        return 1;
      case LevelUnit.ngPerDl:
        return 10;
      case LevelUnit.ngPerMl:
        return 1000;
      case LevelUnit.pmolPerL:
        return molarMass / 1000;
      case LevelUnit.nmolPerL:
        return molarMass;
    }
  }

  double toPgPerMl(double level, LevelUnit unit) => level * pgPerMlIn(unit);

  double fromPgPerMl(double pgPerMl, LevelUnit unit) {
    return pgPerMl / pgPerMlIn(unit);
  }
}

/// A level as the calculator shows it: whole from a thousand up, and with four
/// significant digits below.
double roundLevel(double level) {
  if (!level.isFinite || level == 0) return level;
  if (level.abs() >= 1000) return level.roundToDouble();
  return double.parse(level.toStringAsPrecision(4));
}

/// A level to read, with a dash when there is nothing to show.
String formatLevel(double level, DecimalSeparator separator) {
  if (!level.isFinite) return '—';

  final english = NumberFormat('#,##0.######', 'en').format(roundLevel(level));
  return separator.writeGrouped(english);
}

/// A level to type into a field: as [formatLevel], without grouping.
String formatLevelInput(double level, DecimalSeparator separator) {
  final english = NumberFormat('0.######', 'en').format(roundLevel(level));
  return separator.write(english);
}
