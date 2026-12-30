// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mona/ui/views/levels/forecast_window.dart';

void main() {
  group('forecastShownUntil', () {
    List<FlSpot> spots(List<double> levels) {
      return [
        for (var day = 0; day < levels.length; day++)
          FlSpot(day.toDouble(), levels[day]),
      ];
    }

    test('goes past the peak by half the time it took to reach it', () {
      final levels = spots([9, 8, 7, 6, 5, 4, 3]);
      final forecast = spots([9, 8, 7, 10, 14, 11, 8]);

      // Injected on day 2, the most is added on day 4.
      expect(forecastShownUntil(levels, forecast, 2), 5);
    });

    test('is the injection itself when it adds nothing', () {
      final levels = spots([9, 8, 7, 6]);

      expect(forecastShownUntil(levels, levels, 2), 2);
      expect(forecastShownUntil(const [], const [], 2), 2);
    });
  });

  group('fittedLevelRange', () {
    test('fits the levels, with a little air around them', () {
      final range = fittedLevelRange([100, 200, 150]);

      expect(range.min, closeTo(90, 1e-9));
      expect(range.max, closeTo(215, 1e-9));
    });

    test('never goes below zero', () {
      expect(fittedLevelRange([0, 100]).min, 0);
      expect(fittedLevelRange([]), (min: 0.0, max: 1.0));
    });

    test('does not blow up levels that hardly change', () {
      final range = fittedLevelRange([100, 100]);

      expect(range.max - range.min, greaterThan(20));
    });
  });

  group('nowShare', () {
    test('is the usual one with nothing to show ahead', () {
      expect(nowShare(100, 14), usualNowShare);
      expect(nowShare(100, 14, nextX: 98, shownUntilX: 99), usualNowShare);
    });

    test('is the usual one when what is ahead fits already', () {
      expect(nowShare(100, 14, nextX: 100.5, shownUntilX: 101), usualNowShare);
    });

    test('moves left to leave room for what is ahead', () {
      final share = nowShare(100, 14, nextX: 104, shownUntilX: 107);

      expect(share, closeTo(0.47, 1e-9));
    });

    test('never moves further left than the least', () {
      expect(nowShare(100, 14, nextX: 105, shownUntilX: 130), leastNowShare);
    });

    test('stays put for an injection too far ahead to be shown', () {
      expect(nowShare(100, 14, nextX: 112, shownUntilX: 115), usualNowShare);
    });
  });

  group('niceAxisStep', () {
    test('is 1, 2 or 5 times a power of ten', () {
      expect(niceAxisStep(1), 1);
      expect(niceAxisStep(1.5), 2);
      expect(niceAxisStep(40), 50);
      expect(niceAxisStep(70), 100);
      expect(niceAxisStep(0.3), closeTo(0.5, 1e-9));
    });

    test('is 1 for a step that makes no sense', () {
      expect(niceAxisStep(0), 1);
      expect(niceAxisStep(double.nan), 1);
    });
  });
}
