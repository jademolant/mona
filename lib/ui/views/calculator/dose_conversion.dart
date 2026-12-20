// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:intl/intl.dart';

final RegExp _whitespace = RegExp(r'\s');
final RegExp _decimal = RegExp(r'^-?\d*\.?\d*$');

/// The number the user typed, with a comma or a point before the decimals.
/// NaN when the text is empty or is not a number.
double parseDecimal(String text) {
  final clean = text.replaceAll(_whitespace, '').replaceFirst(',', '.');
  if (!_decimal.hasMatch(clean)) return double.nan;
  return double.tryParse(clean) ?? double.nan;
}

/// Whether [text] holds something that is not a number.
bool isInvalidDecimal(String text) {
  return text.trim().isNotEmpty && parseDecimal(text).isNaN;
}

/// Converts a dose between milligrams, millilitres and syringe ticks.
///
/// A result is NaN when it cannot be computed.
class DoseConversion {
  /// Milligrams in each millilitre of the vial.
  final double concentration;

  /// Millilitres between two ticks of the syringe.
  final double tick;

  const DoseConversion({required this.concentration, required this.tick});

  double mlFromMg(double mg) {
    if (concentration > 0) return mg / concentration;
    return double.nan;
  }

  double ticksFromMg(double mg) => ticksFromMl(mlFromMg(mg));

  double mgFromMl(double ml) => ml * concentration;

  double ticksFromMl(double ml) {
    if (tick > 0) return ml / tick;
    return double.nan;
  }

  double mlFromTicks(double ticks) => ticks * tick;

  double mgFromTicks(double ticks) => mlFromTicks(ticks) * concentration;
}

/// A dose as the calculator shows it: three decimals at most, and a dash when
/// there is nothing to show.
String formatDose(double dose, String locale) {
  if (!dose.isFinite) return '—';

  final rounded = (dose * 1e6).round() / 1e6;
  return NumberFormat('#,##0.###', locale).format(rounded);
}
