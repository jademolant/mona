// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:flutter_test/flutter_test.dart';
import 'package:mona/util/decimal_separator.dart';

void main() {
  group('DecimalSeparator', () {
    test('writes a number with a point', () {
      expect(DecimalSeparator.point.write('0.25'), '0.25');
      expect(DecimalSeparator.point.write('0,25'), '0.25');
    });

    test('writes a number with a comma', () {
      expect(DecimalSeparator.comma.write('0.25'), '0,25');
      expect(DecimalSeparator.comma.write('0,25'), '0,25');
    });

    test('leaves a number without decimals as it is', () {
      expect(DecimalSeparator.comma.write('40'), '40');
      expect(DecimalSeparator.point.write(''), '');
    });

    test('keeps the English thousands separators with a point', () {
      expect(DecimalSeparator.point.writeGrouped('1,234.5'), '1,234.5');
    });

    test('swaps the thousands separators with a comma', () {
      expect(DecimalSeparator.comma.writeGrouped('1,234.5'), '1.234,5');
      expect(DecimalSeparator.comma.writeGrouped('—'), '—');
    });
  });
}
