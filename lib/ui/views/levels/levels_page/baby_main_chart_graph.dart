// SPDX-FileCopyrightText: 2026 Alice Lorido "yakissa" <alice@lori.do>
// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mona/i18n/build_context_extensions.dart';
import 'package:mona/ui/views/levels/chart_time_axis.dart';
import 'package:mona/ui/views/levels/forecast_style.dart';
import 'package:mona/ui/views/levels/forecast_window.dart';
import 'package:mona/ui/views/levels/main_graph_page/chart_viewport.dart';
import 'package:mona/util/decimal_separator.dart';

/// The levels around now, drawn the way the home screen widget draws them:
/// numbered axes over a dashed grid, now marked on the curve and, from the
/// next injection on, the forecast in its own colour.
class BabyMainChartGraph extends StatelessWidget {
  final List<FlSpot> spots;
  final double minX;
  final double maxX;

  final double? nowX;
  final double? nowY;

  /// Where the next injection sits on the curve, when the chart shows it.
  final FlSpot? nextSpot;

  /// How many decimals a level has, and the mark before them.
  final int decimals;
  final DecimalSeparator separator;

  BabyMainChartGraph({
    required this.spots,
    required this.minX,
    required this.maxX,
    required this.decimals,
    required this.separator,
    this.nowX,
    this.nowY,
    this.nextSpot,
  });

  static const double _daysBetweenDates = 3;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (spots.isEmpty) {
      return const SizedBox.shrink();
    }

    final taken = theme.colorScheme.primary;
    final toCome = theme.colorScheme.tertiary;
    final takenArea = taken.withValues(alpha: 0.3);
    final toComeArea = toCome.withValues(alpha: 0.3);
    final next = nextSpot;
    final forecast = forecastShare(next?.x, minX, maxX);
    // fl_chart takes a colour or a gradient, not both.
    final hasForecast = forecast != null;
    final shown = fittedLevelRange(spots.map((spot) => spot.y));
    final levelStep = niceAxisStep((shown.max - shown.min) / 3);
    final gridLine = FlLine(
      color: theme.colorScheme.outlineVariant,
      strokeWidth: 0.6,
      dashArray: const [6, 4],
    );

    return LineChart(
      LineChartData(
        minX: minX,
        maxX: maxX,
        minY: shown.min,
        maxY: shown.max,
        clipData: const FlClipData.all(),
        gridData: FlGridData(
          show: true,
          horizontalInterval: levelStep,
          verticalInterval: _daysBetweenDates,
          getDrawingHorizontalLine: (value) => gridLine,
          getDrawingVerticalLine: (value) => gridLine,
        ),
        borderData: FlBorderData(show: false),
        titlesData: _titlesData(context, levelStep, shown.min),
        lineTouchData: LineTouchData(enabled: false),
        extraLinesData: _nowLine(theme),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: hasForecast ? null : taken,
            gradient: forecastGradient(taken, toCome, forecast),
            barWidth: 2,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              color: hasForecast ? null : takenArea,
              gradient: forecastGradient(takenArea, toComeArea, forecast),
            ),
          ),
          if (nowX != null) _nowDotBar(theme),
          if (next != null) ...futureIntakeBars(next, toCome),
        ],
      ),
    );
  }

  ExtraLinesData? _nowLine(ThemeData theme) {
    if (nowX == null) return null;

    return ExtraLinesData(
      verticalLines: [
        VerticalLine(
          x: nowX!,
          color: theme.colorScheme.tertiary,
          strokeWidth: 2,
          dashArray: [6, 4],
        ),
      ],
    );
  }

  LineChartBarData _nowDotBar(ThemeData theme) {
    return LineChartBarData(
      spots: [FlSpot(nowX!, nowY ?? 0)],
      barWidth: 0,
      dotData: FlDotData(
        show: true,
        getDotPainter: (spot, percent, bar, index) => FlDotCirclePainter(
          radius: 5,
          color: theme.colorScheme.tertiary,
        ),
      ),
    );
  }

  /// The levels on the left, every [levelStep] from [lowest] on, and a date
  /// every few days at the bottom.
  FlTitlesData _titlesData(
    BuildContext context,
    double levelStep,
    double lowest,
  ) {
    final theme = Theme.of(context);
    final style = TextStyle(
      fontSize: 10,
      color: theme.colorScheme.onSurfaceVariant,
    );
    final digits = levelStep < 1 ? math.max(decimals, 1) : 0;
    final dates = DateFormat.Md(context.intlLanguageTag);
    const hidden = AxisTitles(sideTitles: SideTitles(showTitles: false));

    return FlTitlesData(
      show: true,
      leftTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: 36,
          interval: levelStep,
          // Zero is one of the lines; any other lowest level falls between.
          minIncluded: lowest == 0,
          maxIncluded: false,
          getTitlesWidget: (value, meta) {
            final level = separator.write(value.toStringAsFixed(digits));
            return SideTitleWidget(
              meta: meta,
              child: Text(level, style: style),
            );
          },
        ),
      ),
      bottomTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: 22,
          interval: _daysBetweenDates,
          minIncluded: false,
          maxIncluded: false,
          getTitlesWidget: (value, meta) {
            final date = dates.format(chartDate(value));
            return SideTitleWidget(
              meta: meta,
              child: Text(date, style: style),
            );
          },
        ),
      ),
      topTitles: hidden,
      rightTitles: hidden,
    );
  }
}
