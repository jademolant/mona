// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'dart:ui';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mona/ui/views/levels/main_graph_page/chart_viewport.dart';

void main() {
  const twoWeeks = ChartViewport(targetX: 100, daysBefore: 7, daysAfter: 6);
  const YRange fit = (min: 0, max: 400);

  group('ChartViewport horizontal', () {
    test('shows the window around its target', () {
      expect(twoWeeks.minX, 93);
      expect(twoWeeks.maxX, 106);
      expect(twoWeeks.spanX, 13);
    });

    test('panning moves the window without resizing it', () {
      final panned = twoWeeks.panX(-2.5);

      expect(panned.minX, 90.5);
      expect(panned.spanX, 13);
    });

    test('zooming in halves the window and keeps the anchor in place', () {
      const anchor = 96.0;
      final anchorShare = (anchor - twoWeeks.minX) / twoWeeks.spanX;

      final zoomed = twoWeeks.zoomX(2, anchorX: anchor);

      expect(zoomed.spanX, closeTo(6.5, 1e-9));
      expect((anchor - zoomed.minX) / zoomed.spanX, closeTo(anchorShare, 1e-9));
    });

    test('zooming keeps the target at the same share of the window', () {
      final zoomed = twoWeeks.zoomX(0.5, anchorX: 100);

      expect(zoomed.daysBefore / zoomed.spanX, closeTo(7 / 13, 1e-9));
    });

    test('cannot zoom in closer than the minimum span', () {
      final zoomed = twoWeeks.zoomX(1000, anchorX: 100);

      expect(zoomed.spanX, closeTo(ChartViewport.minSpanDays, 1e-9));
    });

    test('cannot zoom out further than the maximum span', () {
      final zoomed = twoWeeks.zoomX(0.001, anchorX: 100);

      expect(zoomed.spanX, closeTo(ChartViewport.maxSpanDays, 1e-9));
    });

    test('ignores a scale that is not a positive number', () {
      expect(twoWeeks.zoomX(0, anchorX: 100), same(twoWeeks));
      expect(twoWeeks.zoomX(double.nan, anchorX: 100), same(twoWeeks));
      expect(twoWeeks.zoomX(double.infinity, anchorX: 100), same(twoWeeks));
    });

    test('a scale of one keeps the window of a preset', () {
      final zoomed = twoWeeks.zoomX(1, anchorX: 97);

      expect(zoomed.hasWindow(7, 6), isTrue);
    });

    test('horizontal changes keep the vertical range', () {
      final zoomedY =
          twoWeeks.zoomY(2, anchorY: 100, shown: fit, fit: fit).yRange;

      final viewport = ChartViewport(
        targetX: 100,
        daysBefore: 7,
        daysAfter: 6,
        yRange: zoomedY,
      );

      expect(viewport.panX(1).yRange, zoomedY);
      expect(viewport.zoomX(2, anchorX: 100).yRange, zoomedY);
      expect(viewport.withTarget(50).yRange, zoomedY);
    });
  });

  group('ChartViewport vertical', () {
    test('fits the data until the user zooms', () {
      expect(twoWeeks.yRange, isNull);
    });

    test('zooming in halves the range and keeps the anchor in place', () {
      final zoomed = twoWeeks.zoomY(2, anchorY: 100, shown: fit, fit: fit);

      expect(zoomed.yRange!.min, closeTo(50, 1e-9));
      expect(zoomed.yRange!.max, closeTo(250, 1e-9));
    });

    test('never shows negative levels', () {
      final zoomed = twoWeeks.zoomY(0.5, anchorY: 300, shown: fit, fit: fit);

      expect(zoomed.yRange!.min, 0);
      expect(zoomed.yRange!.max, closeTo(800, 1e-9));
    });

    test('is limited in both directions', () {
      final zoomedIn = twoWeeks.zoomY(1e6, anchorY: 100, shown: fit, fit: fit);
      final zoomedOut =
          twoWeeks.zoomY(1e-6, anchorY: 100, shown: fit, fit: fit);

      expect(
        zoomedIn.yRange!.max - zoomedIn.yRange!.min,
        closeTo(400 / ChartViewport.maxYZoomIn, 1e-9),
      );
      expect(
        zoomedOut.yRange!.max - zoomedOut.yRange!.min,
        closeTo(400 * ChartViewport.maxYZoomOut, 1e-9),
      );
    });

    test('panning does nothing while the chart fits the data', () {
      expect(twoWeeks.panY(50, fit: fit), same(twoWeeks));
    });

    test('panning moves a zoomed range and stops at zero', () {
      final zoomed = twoWeeks.zoomY(2, anchorY: 100, shown: fit, fit: fit);

      final up = zoomed.panY(30, fit: fit);
      final down = zoomed.panY(-500, fit: fit);

      expect(up.yRange!.min, closeTo(80, 1e-9));
      expect(up.yRange!.max, closeTo(280, 1e-9));
      expect(down.yRange!.min, 0);
      expect(down.yRange!.max, closeTo(200, 1e-9));
    });

    test('choosing a window fits the data again', () {
      final zoomed = twoWeeks.zoomY(2, anchorY: 100, shown: fit, fit: fit);

      expect(zoomed.withWindow(3, 3).yRange, isNull);
      expect(zoomed.withFittedY().yRange, isNull);
      expect(zoomed.withFittedY().hasWindow(7, 6), isTrue);
    });
  });

  group('axisPinchScale', () {
    test('is the ratio of the finger distances', () {
      expect(axisPinchScale(100, 150), 1.5);
      expect(axisPinchScale(200, 100), 0.5);
    });

    test('stays finite when the fingers meet', () {
      expect(axisPinchScale(100, 0), closeTo(0.12, 1e-9));
      expect(axisPinchScale(0, 0), 1);
    });
  });

  group('ChartProjection', () {
    const projection = ChartProjection(
      plot: Rect.fromLTWH(30, 0, 300, 200),
      minX: 90,
      maxX: 100,
      minY: 0,
      maxY: 400,
    );

    test('maps pixels to values', () {
      expect(projection.xAt(30), 90);
      expect(projection.xAt(330), 100);
      expect(projection.yAt(0), 400);
      expect(projection.yAt(200), 0);
    });

    test('maps values back to the same pixels', () {
      final pixel = projection.toPixel(const FlSpot(95, 100));

      expect(pixel, const Offset(180, 150));
      expect(projection.xAt(pixel.dx), 95);
      expect(projection.yAt(pixel.dy), 100);
    });
  });

  group('selectionAt', () {
    const projection = ChartProjection(
      plot: Rect.fromLTWH(0, 0, 100, 100),
      minX: 0,
      maxX: 10,
      minY: 0,
      maxY: 100,
    );
    // pixels: (0,100) (50,50) (100,0)
    const levels = [FlSpot(0, 0), FlSpot(5, 50), FlSpot(10, 100)];
    // pixel: (20,80)
    const intakes = [FlSpot(2, 20)];
    // pixel: (80,40)
    const bloodTests = [FlSpot(8, 60)];

    ChartSelection? tap(Offset at, {ChartSelection? current}) => selectionAt(
          at,
          projection,
          levels: levels,
          bloodTests: bloodTests,
          intakes: intakes,
          current: current,
        );

    test('picks an intake tapped within reach', () {
      expect(tap(const Offset(30, 90)), (series: ChartSeries.intakes, x: 2.0));
    });

    test('picks a blood test tapped within reach', () {
      expect(
        tap(const Offset(85, 45)),
        (series: ChartSeries.bloodTests, x: 8.0),
      );
    });

    test('prefers the intake when both markers are within reach', () {
      const close = [FlSpot(2.5, 25)];

      final picked = selectionAt(
        const Offset(22, 78),
        projection,
        levels: levels,
        bloodTests: close,
        intakes: intakes,
        current: null,
      );

      expect(picked, (series: ChartSeries.intakes, x: 2.0));
    });

    test('picks the level closest in time when no marker is within reach', () {
      expect(tap(const Offset(55, 5)), (series: ChartSeries.levels, x: 5.0));
    });

    test('goes from an intake to its level, to nothing, and back', () {
      const at = Offset(20, 80);

      final first = tap(at);
      final second = tap(at, current: first);
      final third = tap(at, current: second);

      expect(first, (series: ChartSeries.intakes, x: 2.0));
      expect(second, (series: ChartSeries.levels, x: 2.0));
      expect(third, isNull);
    });

    test('picks an intake while the level of another time is shown', () {
      const current = (series: ChartSeries.levels, x: 5.0);

      expect(
        tap(const Offset(20, 80), current: current),
        (series: ChartSeries.intakes, x: 2.0),
      );
    });

    test('dismisses the picked blood test when it is tapped again', () {
      const current = (series: ChartSeries.bloodTests, x: 8.0);

      expect(tap(const Offset(80, 40), current: current), isNull);
    });

    test('switches from one marker to another', () {
      const current = (series: ChartSeries.intakes, x: 2.0);

      expect(
        tap(const Offset(80, 40), current: current),
        (series: ChartSeries.bloodTests, x: 8.0),
      );
    });

    test('dismisses the selection when tapping away from the markers', () {
      const current = (series: ChartSeries.levels, x: 5.0);

      expect(tap(const Offset(55, 5), current: current), isNull);
    });

    test('picks nothing outside the plot', () {
      expect(tap(const Offset(150, 50)), isNull);
    });
  });

  group('isOnCurve', () {
    const projection = ChartProjection(
      plot: Rect.fromLTWH(0, 0, 100, 100),
      minX: 0,
      maxX: 10,
      minY: 0,
      maxY: 100,
    );
    // pixels: (0,100) (50,50) (100,0)
    const levels = [FlSpot(0, 0), FlSpot(5, 50), FlSpot(10, 100)];

    test('holds the curve when the finger is put down close to it', () {
      expect(isOnCurve(const Offset(60, 70), projection, levels), isTrue);
    });

    test('lets go of the curve when the finger is put down far from it', () {
      expect(isOnCurve(const Offset(50, 90), projection, levels), isFalse);
    });

    test('never holds a chart without a curve', () {
      expect(isOnCurve(const Offset(50, 50), projection, []), isFalse);
    });
  });

  group('levelSelectionAt', () {
    const projection = ChartProjection(
      plot: Rect.fromLTWH(0, 0, 100, 100),
      minX: 0,
      maxX: 10,
      minY: 0,
      maxY: 100,
    );
    const levels = [FlSpot(0, 0), FlSpot(5, 50), FlSpot(10, 100)];
    const level = (series: ChartSeries.levels, x: 5.0);

    test('picks the level closest in time to the finger', () {
      expect(levelSelectionAt(const Offset(40, 50), projection, levels), level);
    });

    test('picks the level whatever the height of the finger', () {
      expect(levelSelectionAt(const Offset(40, 0), projection, levels), level);
      expect(levelSelectionAt(const Offset(40, 99), projection, levels), level);
    });

    test('picks nothing without levels', () {
      expect(levelSelectionAt(const Offset(40, 50), projection, []), isNull);
    });
  });

  group('selectedSpotIndex', () {
    const spots = [FlSpot(0, 1), FlSpot(5, 2), FlSpot(10, 3)];

    test('a picked level is shown by the sample closest in time', () {
      expect(
        selectedSpotIndex((series: ChartSeries.levels, x: 6.9), spots),
        1,
      );
      expect(selectedSpotIndex((series: ChartSeries.levels, x: 8), spots), 2);
    });

    test('a picked level outside the window is not shown', () {
      expect(
        selectedSpotIndex((series: ChartSeries.levels, x: 11), spots),
        isNull,
      );
      expect(
        selectedSpotIndex((series: ChartSeries.levels, x: -1), spots),
        isNull,
      );
    });

    test('a picked marker is shown only by itself', () {
      expect(
        selectedSpotIndex((series: ChartSeries.intakes, x: 5), spots),
        1,
      );
      expect(
        selectedSpotIndex((series: ChartSeries.intakes, x: 6), spots),
        isNull,
      );
    });

    test('nothing is shown without spots', () {
      expect(
        selectedSpotIndex((series: ChartSeries.levels, x: 3), const []),
        isNull,
      );
    });
  });

  group('followNextInjection', () {
    const next = (series: ChartSeries.intakes, x: 5.0);

    test('keeps an overdue injection picked while its moment moves on', () {
      const movedOn = [FlSpot(2, 1), FlSpot(5.001, 2)];

      final picked = followNextInjection(next, from: 5, to: 5.001);

      expect(selectedSpotIndex(picked!, movedOn), 1);
    });

    test('keeps the level picked at it too', () {
      const level = (series: ChartSeries.levels, x: 5.0);

      expect(
        followNextInjection(level, from: 5, to: 6),
        (series: ChartSeries.levels, x: 6.0),
      );
    });

    test('leaves anything else picked where it is', () {
      expect(followNextInjection(next, from: 8, to: 9), next);
      expect(followNextInjection(next, from: null, to: 9), next);
      expect(followNextInjection(next, from: 5, to: null), next);
      expect(followNextInjection(null, from: 5, to: 6), isNull);
    });
  });

  group('forecastShare', () {
    test('is where the next injection sits along the chart', () {
      expect(forecastShare(15, 10, 20), 0.5);
      expect(forecastShare(12.5, 10, 20), 0.25);
    });

    test('is the whole chart once the next injection is behind it', () {
      expect(forecastShare(5, 10, 20), 0);
    });

    test('is nothing when the next injection is ahead of the chart', () {
      expect(forecastShare(20, 10, 20), isNull);
      expect(forecastShare(25, 10, 20), isNull);
    });

    test('is nothing without a next injection', () {
      expect(forecastShare(null, 10, 20), isNull);
    });
  });
}
