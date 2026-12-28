// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:flutter_test/flutter_test.dart';
import 'package:mona/ui/views/calculator/dose_conversion.dart';

void main() {
  group('parseDecimal', () {
    test('reads a comma or a point before the decimals', () {
      expect(parseDecimal('0,25'), 0.25);
      expect(parseDecimal('0.25'), 0.25);
      expect(parseDecimal(' 40 '), 40);
      expect(parseDecimal('.5'), 0.5);
    });

    test('is not a number when empty or malformed', () {
      expect(parseDecimal(''), isNaN);
      expect(parseDecimal('abc'), isNaN);
      expect(parseDecimal('1,2,3'), isNaN);
      expect(parseDecimal('-'), isNaN);
    });
  });

  group('isInvalidDecimal', () {
    test('accepts a number and an empty field', () {
      expect(isInvalidDecimal('4,5'), isFalse);
      expect(isInvalidDecimal('  '), isFalse);
    });

    test('rejects anything else', () {
      expect(isInvalidDecimal('4 mg'), isTrue);
    });
  });

  group('DoseConversion', () {
    const conversion = DoseConversion(concentration: 40, tick: 0.01);

    test('finds the millilitres and ticks of a dose in milligrams', () {
      final amounts = conversion.fromMg(4);

      expect(amounts.mg, 4);
      expect(amounts.ml, closeTo(0.1, 1e-12));
      expect(amounts.ticks, closeTo(10, 1e-9));
    });

    test('finds the milligrams and ticks of a dose in millilitres', () {
      final amounts = conversion.fromMl(0.25);

      expect(amounts.mg, closeTo(10, 1e-12));
      expect(amounts.ml, 0.25);
      expect(amounts.ticks, closeTo(25, 1e-9));
    });

    test('finds the milligrams and millilitres of a dose in ticks', () {
      final amounts = conversion.fromTicks(15);

      expect(amounts.mg, closeTo(6, 1e-9));
      expect(amounts.ml, closeTo(0.15, 1e-12));
      expect(amounts.ticks, 15);
    });

    test('finds nothing without an amount', () {
      final amounts = conversion.fromMg(double.nan);

      expect(amounts.ml, isNaN);
      expect(amounts.ticks, isNaN);
    });

    test('knows the ticks but not the milligrams without a vial', () {
      const noVial = DoseConversion(concentration: double.nan, tick: 0.01);

      expect(noVial.fromMg(4).ml, isNaN);
      expect(noVial.fromMg(4).ticks, isNaN);
      expect(noVial.fromMl(0.25).mg, isNaN);
      expect(noVial.fromMl(0.25).ticks, closeTo(25, 1e-9));
    });

    test('knows the millilitres but not the ticks without a syringe', () {
      const noSyringe = DoseConversion(concentration: 40, tick: double.nan);

      expect(noSyringe.fromMg(4).ml, closeTo(0.1, 1e-12));
      expect(noSyringe.fromMg(4).ticks, isNaN);
      expect(noSyringe.fromTicks(15).ml, isNaN);
      expect(noSyringe.fromTicks(15).mg, isNaN);
    });

    test('does not divide by an empty vial or syringe', () {
      const empty = DoseConversion(concentration: 0, tick: 0);

      expect(empty.fromMg(4).ml, isNaN);
      expect(empty.fromMl(0.25).ticks, isNaN);
    });
  });

  group('formatAmountInput', () {
    test('keeps four decimals at most and no trailing zeros', () {
      expect(formatAmountInput(0.1), '0.1');
      expect(formatAmountInput(0.123456), '0.1235');
      expect(formatAmountInput(10), '10');
      expect(formatAmountInput(100), '100');
      expect(formatAmountInput(0), '0');
    });

    test('is empty when there is no amount', () {
      expect(formatAmountInput(double.nan), '');
      expect(formatAmountInput(double.infinity), '');
    });
  });
}
