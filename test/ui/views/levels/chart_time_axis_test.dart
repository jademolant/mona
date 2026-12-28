// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:flutter_test/flutter_test.dart';
import 'package:mona/ui/views/levels/chart_time_axis.dart';

void main() {
  group('chartX and chartDate', () {
    test('are the inverse of each other', () {
      final instant = DateTime.utc(2025, 6, 1, 18, 30);

      expect(chartDate(chartX(instant)).isAtSameMomentAs(instant), isTrue);
    });
  });

  group('timeAxisInterval', () {
    test('leaves windows of three days or more to day labels', () {
      expect(timeAxisInterval(3), isNull);
      expect(timeAxisInterval(14), isNull);
    });

    test('labels every three hours when one day is shown', () {
      expect(timeAxisInterval(1), 3 / 24);
    });

    test('labels every six hours when two days are shown', () {
      expect(timeAxisInterval(2), 6 / 24);
    });

    test('never labels less often than twice a day', () {
      expect(timeAxisInterval(2.9), 12 / 24);
    });
  });
}
