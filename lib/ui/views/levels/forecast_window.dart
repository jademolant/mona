// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:mona/ui/views/levels/main_graph_page/chart_viewport.dart';

/// Where now usually sits along a chart of the levels around now, as a share
/// of its width: most of the chart is what the levels have been.
const double usualNowShare = 0.8;

/// The furthest left now moves to leave room for a forecast.
const double leastNowShare = 0.25;

const double _rightMarginShare = 0.03;

/// Until where a chart goes on to show what the injection at [nextX] leads
/// to: its peak, where the [forecast] is the furthest above the [levels]
/// without it, and some of the fall after it.
double forecastShownUntil(
  List<FlSpot> levels,
  List<FlSpot> forecast,
  double nextX,
) {
  var peakX = nextX;
  var most = 0.0;
  final count = math.min(levels.length, forecast.length);
  for (var index = 0; index < count; index++) {
    final added = forecast[index].y - levels[index].y;
    if (added > most) {
      most = added;
      peakX = forecast[index].x;
    }
  }
  if (peakX <= nextX) return nextX;
  return peakX + (peakX - nextX) / 2;
}

/// Where now sits along a chart that spans [spanX]: at [usualNowShare], or
/// further left to show what the injection at [nextX] leads to, up to
/// [shownUntilX]. An injection too far ahead to be shown moves nothing.
double nowShare(
  double nowX,
  double spanX, {
  double? nextX,
  double? shownUntilX,
}) {
  if (nextX == null || shownUntilX == null) return usualNowShare;
  if (shownUntilX <= nowX || spanX <= 0) return usualNowShare;

  final room = 1 - _rightMarginShare;
  final isNextShown = (nextX - nowX) / spanX <= room - leastNowShare;
  if (!isNextShown) return usualNowShare;

  final share = room - (shownUntilX - nowX) / spanX;
  return share.clamp(leastNowShare, usualNowShare);
}

/// The vertical range in which a small chart shows [levels]: they fill its
/// height, with a little air around them. Levels that hardly change are not
/// blown up: the range is at least a fifth of the highest.
YRange fittedLevelRange(Iterable<double> levels) {
  final highest = levels.fold(0.0, math.max);
  if (highest <= 0) return (min: 0.0, max: 1.0);

  final lowest = levels.fold(highest, math.min);
  final spread = highest - lowest;
  final span = math.max(spread, highest / 5);
  final slack = (span - spread) / 2;
  return (
    min: math.max(lowest - slack - span * 0.1, 0.0),
    max: highest + slack + span * 0.15,
  );
}

/// A step between the lines of an axis that is easy to read: the closest of
/// 1, 2 or 5 times a power of ten that is no smaller than [roughStep].
double niceAxisStep(double roughStep) {
  if (roughStep <= 0 || !roughStep.isFinite) return 1;

  final power = (math.log(roughStep) / math.ln10).floor();
  final magnitude = math.pow(10, power).toDouble();
  final share = roughStep / magnitude;
  if (share <= 1) return magnitude;
  if (share <= 2) return 2 * magnitude;
  if (share <= 5) return 5 * magnitude;
  return 10 * magnitude;
}
