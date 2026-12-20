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

    test('converts milligrams to millilitres and ticks', () {
      expect(conversion.mlFromMg(4), closeTo(0.1, 1e-12));
      expect(conversion.ticksFromMg(4), closeTo(10, 1e-9));
    });

    test('converts millilitres to milligrams and ticks', () {
      expect(conversion.mgFromMl(0.25), closeTo(10, 1e-12));
      expect(conversion.ticksFromMl(0.25), closeTo(25, 1e-9));
    });

    test('converts ticks to millilitres and milligrams', () {
      expect(conversion.mlFromTicks(15), closeTo(0.15, 1e-12));
      expect(conversion.mgFromTicks(15), closeTo(6, 1e-9));
    });

    test('has no result without an amount', () {
      expect(conversion.mlFromMg(double.nan), isNaN);
      expect(conversion.mgFromTicks(double.nan), isNaN);
    });

    test('has no millilitres without a concentration', () {
      const noVial = DoseConversion(concentration: 0, tick: 0.01);

      expect(noVial.mlFromMg(4), isNaN);
      expect(noVial.ticksFromMg(4), isNaN);
    });

    test('has no ticks without a tick value', () {
      const noSyringe = DoseConversion(concentration: 40, tick: double.nan);

      expect(noSyringe.ticksFromMl(0.25), isNaN);
      expect(noSyringe.ticksFromMg(4), isNaN);
    });
  });

  group('formatDose', () {
    test('keeps three decimals at most', () {
      expect(formatDose(0.1, 'en'), '0.1');
      expect(formatDose(0.123456, 'en'), '0.123');
      expect(formatDose(10, 'en'), '10');
    });

    test('uses the decimal mark of the language', () {
      expect(formatDose(0.25, 'es'), '0,25');
    });

    test('shows a dash when there is no result', () {
      expect(formatDose(double.nan, 'en'), '—');
      expect(formatDose(double.infinity, 'en'), '—');
    });
  });
}
