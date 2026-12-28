// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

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

/// One dose, in each of the amounts it can be measured in. An amount is NaN
/// when it cannot be computed.
typedef DoseAmounts = ({double mg, double ml, double ticks});

/// Converts a dose between milligrams, millilitres and syringe ticks.
class DoseConversion {
  /// Milligrams in each millilitre of the vial.
  final double concentration;

  /// Millilitres between two ticks of the syringe.
  final double tick;

  const DoseConversion({required this.concentration, required this.tick});

  DoseAmounts fromMg(double mg) {
    final ml = concentration > 0 ? mg / concentration : double.nan;
    return (mg: mg, ml: ml, ticks: _ticksIn(ml));
  }

  DoseAmounts fromMl(double ml) {
    final mg = concentration > 0 ? ml * concentration : double.nan;
    return (mg: mg, ml: ml, ticks: _ticksIn(ml));
  }

  DoseAmounts fromTicks(double ticks) {
    final ml = tick > 0 ? ticks * tick : double.nan;
    final mg = concentration > 0 ? ml * concentration : double.nan;
    return (mg: mg, ml: ml, ticks: ticks);
  }

  double _ticksIn(double ml) => tick > 0 ? ml / tick : double.nan;
}

final RegExp _trailingZeros = RegExp(r'\.?0+$');

/// An amount to put in a field: four decimals at most, and nothing when there
/// is no amount.
String formatAmountInput(double amount) {
  if (!amount.isFinite) return '';
  return amount.toStringAsFixed(4).replaceFirst(_trailingZeros, '');
}
