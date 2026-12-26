// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

/// The colours of a level curve that turns into a forecast at [share] of its
/// width: [taken] before it and [toCome] after it, with no blend between
/// them. Null when the curve has no forecast.
LinearGradient? forecastGradient(Color taken, Color toCome, double? share) {
  if (share == null) return null;

  return LinearGradient(
    colors: [taken, taken, toCome, toCome],
    stops: [0, share, share, 1],
  );
}

/// The ring around the dot of an intake that is still to come.
FlDotPainter futureIntakeRing(Color color) {
  return FlDotCirclePainter(
    radius: 7,
    color: Colors.transparent,
    strokeWidth: 1.5,
    strokeColor: color,
  );
}

/// The dot of the intake still to come at [spot], inside its ring, as the
/// series that draws it.
LineChartBarData futureIntakeDotBar(FlSpot spot, Color color) {
  return _dotBar(spot, color, FlDotCirclePainter(radius: 3.5, color: color));
}

/// The dot and the ring of the intake still to come at [spot], as the two
/// series that draw them.
List<LineChartBarData> futureIntakeBars(FlSpot spot, Color color) {
  return [
    _dotBar(spot, color, futureIntakeRing(color)),
    futureIntakeDotBar(spot, color),
  ];
}

LineChartBarData _dotBar(FlSpot spot, Color color, FlDotPainter painter) {
  return LineChartBarData(
    spots: [spot],
    color: color,
    barWidth: 0,
    dotData: FlDotData(
      show: true,
      getDotPainter: (spot, percent, bar, index) => painter,
    ),
  );
}
