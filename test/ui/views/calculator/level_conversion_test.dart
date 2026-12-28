// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:flutter_test/flutter_test.dart';
import 'package:mona/ui/views/calculator/level_conversion.dart';
import 'package:mona/util/decimal_separator.dart';

void main() {
  const estradiol = CalculatorHormone.estradiol;
  const testosterone = CalculatorHormone.testosterone;

  group('CalculatorHormone', () {
    test('converts between mass units the same way for every hormone', () {
      for (final hormone in CalculatorHormone.values) {
        final pgPerMl = hormone.toPgPerMl(1, LevelUnit.ngPerMl);

        expect(pgPerMl, 1000);
        expect(hormone.fromPgPerMl(pgPerMl, LevelUnit.ngPerDl), 100);
      }
    });

    test('converts estradiol to molar units with its molar mass', () {
      final pmolPerL = estradiol.fromPgPerMl(100, LevelUnit.pmolPerL);
      final nmolPerL = estradiol.fromPgPerMl(100, LevelUnit.nmolPerL);

      expect(pmolPerL, closeTo(367.13, 0.01));
      expect(nmolPerL, closeTo(0.36713, 0.00001));
    });

    test('converts testosterone to molar units with its molar mass', () {
      final pgPerMl = testosterone.toPgPerMl(1, LevelUnit.ngPerMl);

      final nmolPerL = testosterone.fromPgPerMl(pgPerMl, LevelUnit.nmolPerL);

      expect(nmolPerL, closeTo(3.467, 0.001));
    });

    test('gets the same level back after a round trip', () {
      final pgPerMl = estradiol.toPgPerMl(734.3, LevelUnit.pmolPerL);

      final back = estradiol.fromPgPerMl(pgPerMl, LevelUnit.pmolPerL);

      expect(back, closeTo(734.3, 1e-9));
    });
  });

  group('roundLevel', () {
    test('keeps four significant digits below a thousand', () {
      expect(roundLevel(367.1341), 367.1);
      expect(roundLevel(0.00367134), 0.003671);
    });

    test('keeps no decimals from a thousand up', () {
      expect(roundLevel(3467.4), 3467);
    });

    test('leaves zero and missing levels alone', () {
      expect(roundLevel(0), 0);
      expect(roundLevel(double.nan), isNaN);
    });
  });

  group('formatLevel', () {
    test('groups thousands to read, not to type', () {
      expect(formatLevel(3467.4, DecimalSeparator.point), '3,467');
      expect(formatLevelInput(3467.4, DecimalSeparator.point), '3467');
    });

    test('uses the chosen decimal mark', () {
      expect(formatLevel(0.3671, DecimalSeparator.comma), '0,3671');
      expect(formatLevelInput(0.3671, DecimalSeparator.comma), '0,3671');
      expect(formatLevel(0.3671, DecimalSeparator.point), '0.3671');
    });

    test('groups thousands with a point when decimals take a comma', () {
      expect(formatLevel(34674, DecimalSeparator.comma), '34.674');
    });

    test('shows a dash when there is no level', () {
      expect(formatLevel(double.nan, DecimalSeparator.point), '—');
    });
  });
}
