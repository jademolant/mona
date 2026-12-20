// SPDX-FileCopyrightText: 2026 Alice Lorido "yakissa" <alice@lori.do>
// SPDX-FileContributor: Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: Lesley Caramella "vani11agirl"
// SPDX-FileContributor: Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'dart:math' as math;

import 'package:clock/clock.dart';
import 'package:decimal/decimal.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:mona/data/model/blood_test.dart';
import 'package:mona/data/model/calculator/level_uncertainty.dart';
import 'package:mona/data/model/calculator/posterior_samples.dart';
import 'package:mona/data/model/medication_intake.dart';
import 'package:mona/data/model/units.dart';
import 'package:mona/data/providers/blood_test_provider.dart';
import 'package:mona/data/providers/medication_intake_provider.dart';
import 'package:mona/i18n/build_context_extensions.dart';
import 'package:mona/i18n/helpers/molecule_l10n.dart';
import 'package:mona/i18n/helpers/placement_l10n.dart';
import 'package:mona/i18n/helpers/units_l10n.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/services/preferences_service.dart';
import 'package:mona/ui/constants/dimensions.dart';
import 'package:mona/ui/extensions/estradiol_unit_precision.dart';
import 'package:mona/ui/views/levels/chart_time_axis.dart';
import 'package:mona/ui/views/levels/graph_calculator.dart';
import 'package:mona/ui/views/levels/level_calibration.dart';
import 'package:mona/ui/views/levels/main_graph_page/chart_viewport.dart';
import 'package:provider/provider.dart';

class _ChartConstants {
  static const double maxYPadding = 1.1;
  static const int maxYClampPgMl = 50;
  static const double labelFontSize = 12;
  static const double titleFontSize = 14;
  static const double axesPadding = 8.0;
  static const double bottomReservedSize = 40;
  static const double leftReservedSize = 30;
  static const double borderWidth = 1;
  static const double lineBarWidth = 3;
  static const double intakeDotRadius = 4;
  static const double intakeDotStrokeWidth = 2;
  static const double tooltipPadding = 6;
  static const double tooltipRadius = 8;
}

/// A change to apply to the viewport as it is when the change arrives.
typedef ViewportUpdate = ChartViewport Function(ChartViewport current);

class MainGraph extends StatefulWidget {
  final ChartViewport viewport;
  final ValueChanged<ViewportUpdate> onViewportUpdate;

  const MainGraph({
    super.key,
    required this.viewport,
    required this.onViewportUpdate,
  });

  @override
  State<MainGraph> createState() => _MainGraphState();
}

class _MainGraphState extends State<MainGraph> {
  YRange? _lastFit;
  ChartSelection? _selection;

  // Where each finger on the chart is.
  final Map<int, Offset> _fingers = {};
  Offset? _lastFocalPoint;
  Offset? _lastFingerSpans;
  bool _zoomsX = false;
  bool _zoomsY = false;

  bool get _isGesturing => _fingers.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final medicationIntakeProvider = context.watch<MedicationIntakeProvider>();
    final preferencesProvider = context.watch<PreferencesService>();
    final doCalibration = preferencesProvider.calibrationEnabled;
    final bloodTestProvider = context.watch<BloodTestProvider>();
    final theme = Theme.of(context);
    final unit = preferencesProvider.estradiolUnit;

    if (medicationIntakeProvider.plottableIntakes.isEmpty) {
      return SizedBox.shrink();
    }

    final viewport = widget.viewport;
    final DateTime now = clock.now();
    final double tNow = chartX(now);
    final double tMin = viewport.minX;
    final double tMax = viewport.maxX;
    final DateTime startDate = chartDate(tMin);
    final DateTime endDate = chartDate(tMax);

    final intakes = medicationIntakeProvider.intakes;
    List<BloodTest> bloodTests = bloodTestProvider.estradiolTestsSortedDesc;
    final factor = calculateFactor(bloodTests, intakes, doCalibration);
    final List<FlSpot> spots = GraphCalculator().generateLevelsSpots(
      intakes,
      unit,
      factor: factor,
      tMin: startDate,
      tMax: endDate,
    );
    final List<FlSpot> bloodSpots = GraphCalculator().generateBloodSpots(
      bloodTests,
      unit,
      tMin: startDate,
      tMax: endDate,
    );
    final List<IntakeMarker> intakeMarkers =
        GraphCalculator().generateIntakeMarkers(
      intakes,
      unit,
      factor: factor,
      tMin: startDate,
      tMax: endDate,
    );
    final List<FlSpot> intakeSpots =
        intakeMarkers.map((marker) => marker.spot).toList();
    final uncertainty = LevelUncertainty(intakes, posteriorSamples);
    // The band is costly to draw: it waits for the fingers to lift.
    final BandSpots? band = _isGesturing
        ? null
        : GraphCalculator().generateBandSpots(
            intakes,
            unit,
            uncertainty,
            factor: factor,
            tMin: startDate,
            tMax: endDate,
          );
    FlSpot? todaySpot;

    if (tNow >= tMin && tNow <= tMax) {
      final todayConcentration = GraphCalculator()
          .totalConcentrationAtTime(now, intakes, unit, factor: factor);
      todaySpot = FlSpot(tNow, todayConcentration);
    }

    final double dataMaxY =
        [...spots, ...bloodSpots].map((s) => s.y).fold(0.0, math.max) *
            _ChartConstants.maxYPadding;
    final double dataMinY = [...spots, ...bloodSpots]
        .map((s) => s.y)
        .fold(double.infinity, math.min);
    final double maxYClamp = EstradiolUnit.pg_mL
        .convert(Decimal.fromInt(_ChartConstants.maxYClampPgMl), unit)
        .toDouble();
    final YRange computedFit =
        (min: dataMinY * 0.75, max: math.max(dataMaxY, maxYClamp));
    // The fitted range holds still while fingers are on the chart.
    final YRange fit = _isGesturing ? (_lastFit ?? computedFit) : computedFit;
    _lastFit = fit;
    final YRange shown = viewport.yRange ?? fit;

    // Indexed by [ChartSeries].
    final seriesSpots = [spots, bloodSpots, intakeSpots];
    final selection = _selection;
    final selectedIndex = selection == null
        ? null
        : selectedSpotIndex(selection, seriesSpots[selection.series.index]);
    List<int> showing(ChartSeries series) =>
        selectedIndex != null && selection?.series == series
            ? [selectedIndex]
            : const [];
    final lineBarsData = [
      _buildLineBarData(spots, theme, showing(ChartSeries.levels)),
      _buildBloodTestData(bloodSpots, theme, showing(ChartSeries.bloodTests)),
      _buildIntakeData(intakeSpots, theme, showing(ChartSeries.intakes)),
      if (band != null) ...[
        _buildBandBoundData(band.low),
        _buildBandBoundData(band.high),
      ],
    ];

    return Row(
      textDirection: TextDirection.ltr,
      children: [
        Padding(
          padding: const EdgeInsets.only(
              right: _ChartConstants.axesPadding, left: 2),
          child: RotatedBox(
            quarterTurns: -1,
            child: Text('${t.concentration} (${unit.localizedName})',
                style:
                    const TextStyle(fontSize: _ChartConstants.titleFontSize)),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(
                right: borderPadding, top: 8.0, bottom: 8.0),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final projection = ChartProjection(
                  plot: Rect.fromLTRB(
                    _ChartConstants.leftReservedSize +
                        _ChartConstants.borderWidth,
                    _ChartConstants.borderWidth,
                    constraints.maxWidth - _ChartConstants.borderWidth,
                    constraints.maxHeight -
                        _ChartConstants.bottomReservedSize -
                        _ChartConstants.borderWidth,
                  ),
                  minX: tMin,
                  maxX: tMax,
                  minY: shown.min,
                  maxY: shown.max,
                );

                return Listener(
                  onPointerDown: _trackFinger,
                  onPointerMove: _trackFinger,
                  onPointerUp: _releaseFinger,
                  onPointerCancel: _releaseFinger,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTapUp: (details) => setState(() {
                      _selection = selectionAt(
                        details.localPosition,
                        projection,
                        levels: spots,
                        bloodTests: bloodSpots,
                        intakes: intakeSpots,
                        current: selectedIndex == null ? null : selection,
                      );
                    }),
                    onScaleStart: _onScaleStart,
                    onScaleUpdate: (details) =>
                        _onScaleUpdate(details, projection, fit),
                    onScaleEnd: (_) => _lastFocalPoint = null,
                    // The chart only draws: every touch is handled here.
                    child: IgnorePointer(
                      child: LineChart(
                        LineChartData(
                          minX: tMin,
                          maxX: tMax,
                          minY: shown.min,
                          maxY: shown.max,
                          clipData: const FlClipData.all(),
                          gridData: FlGridData(
                            show: true,
                            getDrawingHorizontalLine: (value) => FlLine(
                              color: theme.colorScheme.outlineVariant,
                              strokeWidth: 0.4,
                              dashArray: const [8, 4],
                            ),
                            getDrawingVerticalLine: (value) => FlLine(
                              color: theme.colorScheme.outlineVariant,
                              strokeWidth: 0.4,
                              dashArray: const [8, 4],
                            ),
                          ),
                          titlesData:
                              _buildTitlesData(context, unit, viewport.spanX),
                          borderData: FlBorderData(
                            show: true,
                            border: Border.all(
                              color: theme.colorScheme.outlineVariant,
                              width: _ChartConstants.borderWidth,
                            ),
                          ),
                          lineBarsData: lineBarsData,
                          betweenBarsData: [
                            if (band != null)
                              BetweenBarsData(
                                fromIndex: ChartSeries.values.length,
                                toIndex: ChartSeries.values.length + 1,
                                color: theme.colorScheme.secondary
                                    .withValues(alpha: 0.3),
                              ),
                          ],
                          showingTooltipIndicators: [
                            if (selection != null && selectedIndex != null)
                              ShowingTooltipIndicators([
                                LineBarSpot(
                                  lineBarsData[selection.series.index],
                                  selection.series.index,
                                  seriesSpots[selection.series.index]
                                      [selectedIndex],
                                ),
                              ]),
                          ],
                          lineTouchData: _buildLineTouchData(context, theme,
                              unit, bloodTests, intakeMarkers, uncertainty,
                              viewport.spanX),
                          extraLinesData: _buildTodayVerticalLine(theme,
                              todaySpot, tNow, unit, Directionality.of(context)),
                        ),
                        duration: _isGesturing &&
                                !preferencesProvider.slimeModeEnabled
                            ? Duration.zero
                            : const Duration(milliseconds: 150),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  void _trackFinger(PointerEvent event) {
    final isNewGesture = !_isGesturing;
    _fingers[event.pointer] = event.localPosition;
    if (isNewGesture) setState(() {});
  }

  void _releaseFinger(PointerEvent event) {
    _fingers.remove(event.pointer);
    if (!_isGesturing) setState(() {});
  }

  /// How far apart two fingers are along each axis; null with fewer fingers.
  Offset? _fingerSpans() {
    if (_fingers.length < 2) return null;

    final [a, b, ...] = _fingers.values.toList();
    return Offset((a.dx - b.dx).abs(), (a.dy - b.dy).abs());
  }

  void _onScaleStart(ScaleStartDetails details) {
    final spans = _fingerSpans();
    _lastFocalPoint = details.localFocalPoint;
    _lastFingerSpans = spans;
    // An axis zooms only if the fingers start far enough apart along it.
    _zoomsX = spans != null && spans.dx >= minPinchSpan;
    _zoomsY = spans != null && spans.dy >= minPinchSpan;
  }

  void _onScaleUpdate(
      ScaleUpdateDetails details, ChartProjection projection, YRange fit) {
    final focalPoint = details.localFocalPoint;
    final lastFocalPoint = _lastFocalPoint ?? focalPoint;
    final spans = _fingerSpans();
    final lastSpans = _lastFingerSpans;
    _lastFocalPoint = focalPoint;
    _lastFingerSpans = spans;

    final moved = focalPoint - lastFocalPoint;
    var scaleX = 1.0;
    var scaleY = 1.0;
    if (spans != null && lastSpans != null) {
      if (_zoomsX) scaleX = axisPinchScale(lastSpans.dx, spans.dx);
      if (_zoomsY) scaleY = axisPinchScale(lastSpans.dy, spans.dy);
    }
    final anchorX = projection.xAt(lastFocalPoint.dx);
    final anchorY = projection.yAt(lastFocalPoint.dy);
    final plot = projection.plot;
    if (plot.width <= 0 || plot.height <= 0) return;

    widget.onViewportUpdate((current) {
      var viewport = current.zoomX(scaleX, anchorX: anchorX);
      if (scaleY != 1.0) {
        viewport = viewport.zoomY(scaleY,
            anchorY: anchorY, shown: current.yRange ?? fit, fit: fit);
      }

      viewport = viewport.panX(-moved.dx / plot.width * viewport.spanX);
      final yRange = viewport.yRange;
      if (yRange == null) return viewport;
      return viewport.panY(
          moved.dy / plot.height * (yRange.max - yRange.min),
          fit: fit);
    });
  }

  ExtraLinesData? _buildTodayVerticalLine(ThemeData theme, FlSpot? todaySpot,
      double nowX, EstradiolUnit unit, TextDirection textDirection) {
    if (todaySpot == null) return null;

    final nowLabel =
        '${t.chartNowConcentration(value: todaySpot.y.toStringAsFixed(unit.decimalsToDisplay))} ${unit.localizedName}';

    return ExtraLinesData(
      verticalLines: [
        VerticalLine(
          x: nowX,
          color: theme.colorScheme.tertiary,
          strokeWidth: 2,
          dashArray: [6, 4],
          label: VerticalLineLabel(
            show: true,
            labelResolver: (_) => textDirection == TextDirection.rtl
                ? '\u2067$nowLabel\u2069'
                : nowLabel,
            style: TextStyle(fontSize: 11, color: theme.colorScheme.tertiary),
          ),
        )
      ],
      extraLinesOnTop: true,
    );
  }

  LineChartBarData _buildLineBarData(
      List<FlSpot> spots, ThemeData theme, List<int> showingIndicators) {
    return LineChartBarData(
      spots: spots,
      showingIndicators: showingIndicators,
      isCurved: true,
      color: theme.colorScheme.primary,
      barWidth: _ChartConstants.lineBarWidth,
      dotData: FlDotData(show: false),
      belowBarData: BarAreaData(
        show: true,
        color: theme.colorScheme.primary.withValues(alpha: 0.3),
      ),
    );
  }

  LineChartBarData _buildBloodTestData(List<FlSpot> bloodSpots, ThemeData theme,
      List<int> showingIndicators) {
    return LineChartBarData(
      spots: bloodSpots,
      showingIndicators: showingIndicators,
      isCurved: false,
      color: theme.colorScheme.tertiary,
      barWidth: 0,
      dotData: FlDotData(show: true),
    );
  }

  LineChartBarData _buildIntakeData(List<FlSpot> intakeSpots, ThemeData theme,
      List<int> showingIndicators) {
    return LineChartBarData(
      spots: intakeSpots,
      showingIndicators: showingIndicators,
      isCurved: false,
      color: theme.colorScheme.primary,
      barWidth: 0,
      dotData: FlDotData(
        show: true,
        getDotPainter: (spot, percent, bar, index) => FlDotCirclePainter(
          radius: _ChartConstants.intakeDotRadius,
          color: theme.colorScheme.surface,
          strokeWidth: _ChartConstants.intakeDotStrokeWidth,
          strokeColor: theme.colorScheme.primary,
        ),
      ),
    );
  }

  /// One invisible edge of the uncertainty band.
  LineChartBarData _buildBandBoundData(List<FlSpot> spots) {
    return LineChartBarData(
      spots: spots,
      isCurved: true,
      color: Colors.transparent,
      barWidth: 0,
      dotData: FlDotData(show: false),
    );
  }

  LineTouchData _buildLineTouchData(
      BuildContext context,
      ThemeData theme,
      EstradiolUnit unit,
      List<BloodTest> bloodTests,
      List<IntakeMarker> intakeMarkers,
      LevelUncertainty uncertainty,
      double spanDays) {
    final withTime = timeAxisInterval(spanDays) != null;

    return LineTouchData(
      handleBuiltInTouches: false,
      getTouchedSpotIndicator: (barData, spotIndexes) {
        return spotIndexes.map((index) {
          return TouchedSpotIndicatorData(
            FlLine(color: theme.colorScheme.tertiary, strokeWidth: 3),
            FlDotData(
              getDotPainter: (spot, percent, bar, i) => FlDotCirclePainter(
                radius: 8,
                color: theme.colorScheme.tertiary,
              ),
            ),
          );
        }).toList();
      },
      touchTooltipData: LineTouchTooltipData(
        getTooltipColor: (touchedSpots) => theme.colorScheme.tertiaryContainer,
        tooltipBorderRadius:
            BorderRadius.circular(_ChartConstants.tooltipRadius),
        tooltipPadding: const EdgeInsets.all(_ChartConstants.tooltipPadding),
        maxContentWidth: 220,
        fitInsideHorizontally: true,
        fitInsideVertically: true,
        getTooltipItems: (touchedSpots) {
          return touchedSpots.map((spot) {
            final date = _getDateLabel(spot.x, context, withTime: withTime);
            final String text = switch (ChartSeries.values[spot.barIndex]) {
              ChartSeries.levels =>
                '${t.chartLevelTooltip(date: date, level: _levelWithRange(spot, unit, uncertainty))} ${unit.localizedName}',
              ChartSeries.bloodTests =>
                '${t.chartBloodTestLevelTooltip(date: date, level: '${bloodTests.comparisonAt(spot.x).prefix}${spot.y.toStringAsFixed(unit.decimalsToDisplay + 1)}')} ${unit.localizedName}',
              ChartSeries.intakes => intakeMarkers
                  .where((marker) => marker.spot.x == spot.x)
                  .map((marker) => _intakeLabel(marker.intake, context))
                  .join('\n'),
            };
            return LineTooltipItem(
              text,
              theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onTertiaryContainer) ??
                  const TextStyle(),
              textDirection: Directionality.of(context),
            );
          }).toList();
        },
      ),
    );
  }

  FlTitlesData _buildTitlesData(
      BuildContext context, EstradiolUnit unit, double spanDays) {
    final hourlyInterval = timeAxisInterval(spanDays);

    return FlTitlesData(
      show: true,
      bottomTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: _ChartConstants.bottomReservedSize,
          interval: hourlyInterval,
          minIncluded: hourlyInterval == null,
          maxIncluded: hourlyInterval == null,
          getTitlesWidget: (value, meta) {
            return SideTitleWidget(
              meta: meta,
              space: _ChartConstants.axesPadding,
              child: Transform.rotate(
                angle: -math.pi / 4,
                child: Text(
                  hourlyInterval == null
                      ? _getDateLabel(value, context)
                      : _getTimeLabel(value, context),
                  style: const TextStyle(
                    fontSize: _ChartConstants.labelFontSize,
                  ),
                ),
              ),
            );
          },
        ),
      ),
      leftTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: _ChartConstants.leftReservedSize,
          getTitlesWidget: (value, meta) {
            return Text(value.toStringAsFixed(unit.decimalsToDisplay),
                style:
                    const TextStyle(fontSize: _ChartConstants.labelFontSize));
          },
        ),
      ),
      topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
      rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
    );
  }

  String _getDateLabel(double value, BuildContext context,
      {bool withTime = false}) {
    final date = chartDate(value).toLocal();
    final format = DateFormat.Md(context.intlLanguageTag);
    return (withTime ? format.add_Hm() : format).format(date);
  }

  String _getTimeLabel(double value, BuildContext context) {
    final date = chartDate(value).toLocal();
    return DateFormat.Hm(context.intlLanguageTag).format(date);
  }

  /// The level, followed by the range the uncertainty band gives it.
  String _levelWithRange(
      FlSpot spot, EstradiolUnit unit, LevelUncertainty uncertainty) {
    final level = spot.y.toStringAsFixed(unit.decimalsToDisplay + 1);
    final spread = uncertainty.relativeBandAt(chartDate(spot.x));
    if (spread == noSpread) return level;

    final low = (spot.y * spread.low).toStringAsFixed(unit.decimalsToDisplay);
    final high =
        (spot.y * spread.high).toStringAsFixed(unit.decimalsToDisplay);
    return '$level ($low–$high)';
  }

  /// When the intake was taken, how much of what, and where.
  String _intakeLabel(MedicationIntake intake, BuildContext context) {
    final taken = DateFormat.yMMMd(context.intlLanguageTag)
        .add_jm()
        .format(intake.takenDateTime!.toLocal());
    final dose =
        '${intake.takenDose} ${intake.molecule.localizedUnit(intake.dosingBasis)} • '
        '${intake.molecule.localizedNameWithEster(intake.ester)}';
    final placements =
        intake.placements.map((p) => p.localizedName).join(', ');

    return [taken, dose, if (placements.isNotEmpty) placements].join('\n');
  }
}
