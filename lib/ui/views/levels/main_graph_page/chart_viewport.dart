// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'dart:math' as math;
import 'dart:ui';

import 'package:fl_chart/fl_chart.dart';

/// A vertical range of the chart, in the displayed estradiol unit.
typedef YRange = ({double min, double max});

/// The part of the chart that is visible.
///
/// Horizontally, a window of [daysBefore] and [daysAfter] around [targetX]
/// (in chart days, see `chartX`). Vertically, either a range the user chose by
/// pinching, or none: the chart then fits itself to the data.
class ChartViewport {
  static const double minSpanDays = 1;
  static const double maxSpanDays = 2 * 365;

  /// How far the vertical range may be zoomed in and out, relative to the
  /// range that fits the data.
  static const double maxYZoomIn = 50;
  static const double maxYZoomOut = 4;

  final double targetX;
  final double daysBefore;
  final double daysAfter;
  final YRange? yRange;

  const ChartViewport({
    required this.targetX,
    required this.daysBefore,
    required this.daysAfter,
    this.yRange,
  });

  double get minX => targetX - daysBefore;
  double get maxX => targetX + daysAfter;
  double get spanX => daysBefore + daysAfter;

  /// Moves the window to [targetX], keeping its width and vertical range.
  ChartViewport withTarget(double targetX) => ChartViewport(
        targetX: targetX,
        daysBefore: daysBefore,
        daysAfter: daysAfter,
        yRange: yRange,
      );

  /// Sets the width of the window and fits the vertical range to the data.
  ChartViewport withWindow(double daysBefore, double daysAfter) =>
      ChartViewport(
        targetX: targetX,
        daysBefore: daysBefore,
        daysAfter: daysAfter,
      );

  /// Fits the vertical range to the data again.
  ChartViewport withFittedY() => withWindow(daysBefore, daysAfter);

  bool hasWindow(double daysBefore, double daysAfter) =>
      this.daysBefore == daysBefore && this.daysAfter == daysAfter;

  ChartViewport panX(double days) => withTarget(targetX + days);

  /// Zooms horizontally by [scale] (> 1 zooms in), keeping [anchorX] under
  /// the fingers.
  ChartViewport zoomX(double scale, {required double anchorX}) {
    if (!scale.isFinite || scale <= 0) return this;

    final newSpan = math.min(math.max(spanX / scale, minSpanDays), maxSpanDays);
    if (newSpan == spanX) return this;

    final newMinX = anchorX - (anchorX - minX) * (newSpan / spanX);
    final beforeShare = daysBefore / spanX;
    return ChartViewport(
      targetX: newMinX + beforeShare * newSpan,
      daysBefore: beforeShare * newSpan,
      daysAfter: (1 - beforeShare) * newSpan,
      yRange: yRange,
    );
  }

  /// Zooms vertically by [scale] (> 1 zooms in), keeping [anchorY] under the
  /// fingers. [shown] is the range currently displayed and [fit] the range
  /// that fits the data.
  ChartViewport zoomY(
    double scale, {
    required double anchorY,
    required YRange shown,
    required YRange fit,
  }) {
    if (!scale.isFinite || scale <= 0) return this;

    final shownSpan = shown.max - shown.min;
    final fitSpan = fit.max - fit.min;
    if (shownSpan <= 0 || fitSpan <= 0) return this;

    final smallest = fitSpan / maxYZoomIn;
    final largest = fitSpan * maxYZoomOut;
    final newSpan = math.min(math.max(shownSpan / scale, smallest), largest);
    if (newSpan == shownSpan) return this;

    final newMin = anchorY - (anchorY - shown.min) * (newSpan / shownSpan);
    return _withYRange(newMin, newSpan, fit);
  }

  /// Moves the vertical range by [delta]. Does nothing while the chart fits
  /// itself to the data.
  ChartViewport panY(double delta, {required YRange fit}) {
    final range = yRange;
    if (range == null) return this;

    return _withYRange(range.min + delta, range.max - range.min, fit);
  }

  // Levels are never negative, and the data should stay reachable.
  ChartViewport _withYRange(double min, double span, YRange fit) {
    final highestMin = math.max(0.0, fit.max * maxYZoomOut - span);
    final clampedMin = math.min(math.max(min, 0.0), highestMin);
    return ChartViewport(
      targetX: targetX,
      daysBefore: daysBefore,
      daysAfter: daysAfter,
      yRange: (min: clampedMin, max: clampedMin + span),
    );
  }
}

/// Maps chart values to pixels of the plot area and back.
class ChartProjection {
  final Rect plot;
  final double minX;
  final double maxX;
  final double minY;
  final double maxY;

  const ChartProjection({
    required this.plot,
    required this.minX,
    required this.maxX,
    required this.minY,
    required this.maxY,
  });

  double xAt(double dx) => minX + (dx - plot.left) / plot.width * (maxX - minX);

  double yAt(double dy) => maxY - (dy - plot.top) / plot.height * (maxY - minY);

  Offset toPixel(FlSpot spot) => Offset(
        plot.left + (spot.x - minX) / (maxX - minX) * plot.width,
        plot.top + (maxY - spot.y) / (maxY - minY) * plot.height,
      );
}

/// Below this distance between two fingers along an axis, the pinch says
/// nothing reliable about that axis.
const double minPinchSpan = 48;

/// How much one axis is scaled when the distance between two fingers along it
/// goes from [previousSpan] to [currentSpan].
double axisPinchScale(double previousSpan, double currentSpan) {
  const floor = minPinchSpan / 4;
  return math.max(currentSpan, floor) / math.max(previousSpan, floor);
}

/// How far along a chart from [minX] to [maxX] the forecast begins, as a share
/// of its width: at [nextX], the next injection. Null when the chart shows no
/// forecast.
double? forecastShare(double? nextX, double minX, double maxX) {
  if (nextX == null || nextX >= maxX || maxX <= minX) return null;
  return ((nextX - minX) / (maxX - minX)).clamp(0.0, 1.0);
}

/// The series of the chart, in the order they are given to fl_chart.
enum ChartSeries { levels, bloodTests, intakes }

/// A spot the user picked, identified by its series and its x value.
typedef ChartSelection = ({ChartSeries series, double x});

/// Fingers are not precise: a marker is picked when tapped this close to it.
const double tapRadius = 24;

/// What a tap at [tap] picks.
///
/// A marker (intake first, then blood test) close to the tap wins. Tapping a
/// picked intake again picks the level at its time, and once more dismisses
/// it. Tapping a picked blood test again, or anywhere else while something is
/// picked, dismisses it. Otherwise the tap picks the level at that time.
ChartSelection? selectionAt(
  Offset tap,
  ChartProjection projection, {
  required List<FlSpot> levels,
  required List<FlSpot> bloodTests,
  required List<FlSpot> intakes,
  required ChartSelection? current,
}) {
  ChartSelection? marker(ChartSeries series, List<FlSpot> spots) {
    double distance(FlSpot spot) => (projection.toPixel(spot) - tap).distance;
    final spot = _nearest(spots, distance, within: tapRadius);
    return spot == null ? null : (series: series, x: spot.x);
  }

  final intake = marker(ChartSeries.intakes, intakes);
  if (intake != null) {
    final level = (series: ChartSeries.levels, x: intake.x);
    if (current == intake) return level;
    return current == level ? null : intake;
  }
  final picked = marker(ChartSeries.bloodTests, bloodTests);
  if (picked != null) return picked == current ? null : picked;
  if (current != null || !projection.plot.contains(tap)) return null;

  return levelSelectionAt(tap, projection, levels);
}

/// A finger put down this close to the level curve takes hold of it.
const double curveReach = 32;

/// Whether a finger put down at [position] is on the level curve: dragging it
/// then follows the level along the curve instead of moving the chart.
bool isOnCurve(
  Offset position,
  ChartProjection projection,
  List<FlSpot> levels,
) {
  for (final spot in levels) {
    final distance = (projection.toPixel(spot) - position).distance;
    if (distance <= curveReach) return true;
  }
  return false;
}

/// The level at the time under a finger at [position], wherever the finger is
/// vertically.
ChartSelection? levelSelectionAt(
  Offset position,
  ChartProjection projection,
  List<FlSpot> levels,
) {
  final x = projection.xAt(position.dx);
  final level = _nearest(levels, (s) => (s.x - x).abs());
  return level == null ? null : (series: ChartSeries.levels, x: level.x);
}

/// What is picked once the next injection has moved from [from] to [to].
///
/// An overdue injection is due now, so it moves on every time the chart is
/// drawn: what was picked at it goes with it.
ChartSelection? followNextInjection(
  ChartSelection? selection, {
  required double? from,
  required double? to,
}) {
  if (selection == null || to == null || selection.x != from) return selection;
  return (series: selection.series, x: to);
}

/// The index of the picked spot in the [spots] of its series, or null when it
/// is not shown.
///
/// The levels are sampled anew for every window, so the sample closest in time
/// stands for a picked level. A marker has to be the very one that was picked.
int? selectedSpotIndex(ChartSelection selection, List<FlSpot> spots) {
  if (spots.isEmpty) return null;

  final x = selection.x;
  final nearest = _nearest(spots, (s) => (s.x - x).abs())!;
  final isShown = selection.series == ChartSeries.levels
      ? x >= spots.first.x && x <= spots.last.x
      : nearest.x == x;
  return isShown ? spots.indexOf(nearest) : null;
}

FlSpot? _nearest(
  List<FlSpot> spots,
  double Function(FlSpot spot) distance, {
  double within = double.infinity,
}) {
  FlSpot? nearest;
  var nearestDistance = within;
  for (final spot in spots) {
    final d = distance(spot);
    if (d <= nearestDistance) {
      nearest = spot;
      nearestDistance = d;
    }
  }
  return nearest;
}
